/*******************************************************************
 * FreeSpeech - P2P Encrypted Messaging
 * -----------------------------------------------------------------------
 * Copyright (c) 2024-2026 Thomas Gourgnier
 * Licensed under the GNU Affero General Public License v3.0 or later.
 * SPDX-License-Identifier: AGPL-3.0-or-later
 *******************************************************************/

namespace FreeSpeech.Client.Attachments;

/// <summary>Limits on the files a profile keeps. Nothing is limited by default; the application stores the user's choice.</summary>
public sealed record StoragePolicy
{
    /// <summary>Most bytes the attachments may take; no further file is accepted beyond. Null = no limit.</summary>
    public long? QuotaBytes { get; init; }

    /// <summary>Files kept longer than this are deleted. Null = kept for ever.</summary>
    public int? MaxAgeDays { get; init; }

    /// <summary>Above this share of the quota, the least recently served files are deleted...</summary>
    public int CleanAbovePercent { get; init; } = 80;

    /// <summary>...until the files take no more than this share.</summary>
    public int CleanDownToPercent { get; init; } = 70;
}

/// <summary>What a cleanup deleted.</summary>
public readonly record struct CleanupResult(int Files, long Bytes);
