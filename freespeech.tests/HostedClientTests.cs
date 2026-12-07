/*******************************************************************
 * FreeSpeech - P2P Encrypted Messaging
 * -----------------------------------------------------------------------
 * Copyright (c) 2024-2026 Thomas Gourgnier
 * Licensed under the GNU Affero General Public License v3.0 or later.
 * SPDX-License-Identifier: AGPL-3.0-or-later
 *******************************************************************/

using System.Text.Json;
using FreeSpeech.Client;
using FreeSpeech.Client.Attachments;
using FreeSpeech.Client.Contacts;

namespace FreeSpeech.Tests;

/// <summary>What a hosted client relies on: the "kind" mark of a card, and the quota and cleanup of the files.</summary>
public class HostedClientTests : IDisposable
{
    private readonly string _root = Path.Combine(Path.GetTempPath(), "fs-host-" + Guid.NewGuid().ToString("N"));

    private AttachmentService NewService() =>
        new(new AttachmentStore(Path.Combine(_root, "profile")), (_, _, _) => Task.FromResult(false), _ => { });

    private AttachmentRecord Add(AttachmentService service, string name, int size, long ts)
    {
        Directory.CreateDirectory(_root);
        var path = Path.Combine(_root, name);
        var bytes = new byte[size];
        Random.Shared.NextBytes(bytes);
        File.WriteAllBytes(path, bytes);
        return service.Prepare("me", "peer", path, ts).Record;
    }

    [Fact]
    public void KindMark_isOmittedForAnOrdinaryClient_andCarriedForAHostedOne()
    {
        var card = new ContactCard { Nickname = "n", DiscoveryId = "d", EncryptionPublicKey = "e", SigningPublicKey = "s" };
        Assert.DoesNotContain("\"kind\"", JsonSerializer.Serialize(card));
        card.Kind = ClientKinds.Hosted;
        Assert.Equal(ClientKinds.Hosted, ContactExchangeService.DeserializeCard(ContactExchangeService.SerializeCard(card))!.Kind);
    }

    [Fact]
    public void Quota_refusesAFurtherFile()
    {
        var service = NewService();
        Add(service, "a.bin", 40_000, 1);
        service.Storage = new StoragePolicy { QuotaBytes = 60_000 };
        var error = Assert.Throws<CodedInvalidOperationException>(() => Add(service, "b.bin", 40_000, 2));
        Assert.Equal("quota_exceeded", error.Code);
    }

    [Fact]
    public void Cleanup_aboveTheHighMark_deletesTheLeastRecentlyServed_downToTheLowMark()
    {
        var service = NewService();
        var served = Add(service, "a.bin", 40_000, 1);
        var idle = Add(service, "b.bin", 40_000, 2);
        served.LastActivityAt = DateTime.UtcNow.AddDays(-10);
        served.LastServedAt = DateTime.UtcNow;
        idle.LastActivityAt = DateTime.UtcNow.AddDays(-1);
        service.Storage = new StoragePolicy { QuotaBytes = 90_000 };

        Assert.Equal(1, service.Clean().Files);
        Assert.Equal(AttachmentState.Removed, idle.State);
        Assert.Equal(AttachmentState.Complete, served.State);
        Assert.Equal(0, service.Clean().Files);
    }

    [Fact]
    public void Cleanup_deletesFilesPastTheirAge_only()
    {
        var service = NewService();
        var old = Add(service, "a.bin", 1_000, 1);
        var recent = Add(service, "b.bin", 1_000, 2);
        old.LastActivityAt = DateTime.UtcNow.AddDays(-400);

        Assert.Equal(0, service.Clean().Files);   // no policy, nothing is touched
        service.Storage = new StoragePolicy { MaxAgeDays = 365 };
        Assert.Equal(1, service.Clean().Files);
        Assert.Equal(AttachmentState.Removed, old.State);
        Assert.Equal(AttachmentState.Complete, recent.State);
    }

    public void Dispose()
    {
        Microsoft.Data.Sqlite.SqliteConnection.ClearAllPools();
        try { Directory.Delete(_root, recursive: true); }
        catch (IOException) { /* a handle still open: the temp folder is cleaned by the system */ }
    }
}
