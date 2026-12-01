/*******************************************************************
 * FreeSpeech - P2P Encrypted Messaging
 * -----------------------------------------------------------------------
 * Copyright (c) 2024-2026 Thomas Gourgnier
 * Licensed under the GNU Affero General Public License v3.0 or later.
 * SPDX-License-Identifier: AGPL-3.0-or-later
 *******************************************************************/

namespace FreeSpeech.Client.Relay;

/// <summary>
/// What a client needs to prove its identity to a relay server (protocol §11): both public keys, and the signing seed that
/// answers the server's challenge. The seed never leaves the process.
/// </summary>
public sealed record RegisterAuth(byte[] EncPublicKey, byte[] SignPublicKey, byte[] SignSeed);

/// <summary>What a device registers so a relay server can wake it (protocol §9): push network and its token. The relay picks the gateway.</summary>
public sealed record PushTokenInfo(string Platform, string Token);
