Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376380;
	b=aGXTvxs4D2MA044quJwCrSFNHdUgg5sjgqm+svC1pPoE43I4n1Ku+8VlnH2x0uFeGLRT
	 yhRpIeAbcepiS5HhZymXw+MQJE9A59a7RfJEgJOx0cNMTI6PYD8Rb9txKZ5a7vJoT+HQC
	 8d/VfbOYJFIosAXdPYjCH5obGr/Yin7FvCQFgClfV4pf1zfCQqWN13Vss085K43MGc1Np
	 BDzSObrpkQfbpvUKu+w9acOfMTgyQAkg6MFY2BQ0S0q5X4dXTK95tw1ac1wYJZWraQ94p
	 6HKDlIzGLTTMFhAcWTJjOwxLZsNSpqoM7IWZ46gBmpEA9xwErN5jgwnLzZTxVVYDpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=CPCeaYI4O9sntkQD9Su3w/KHosJ+kNZApIgR6CnWolM=;
	b=H7D8q0AQfCAVgIh2ROzwsPssX/mpOGOjXtfgtGu2HDLohA9A2OGxBtDTpLXn3I3rUUXa
	 WUO7iQ+WE+f+OJm/g4k9xCb7h6Dg5oqbFhlPJmt+64y9JmVbZgRVW2AxP04Bu/bZAzdYn
	 OTzVGbyBCmV/IaubU8I8MJxTWOsHe3GPgykgiN8Phf4r73mj4s/cUohLuAvT8fdDy8QN+
	 uX+hM2k210s9fh97e/KpSoLNJuOXqBQSEIRdKMtdLu+c/7FWyTla9GHJhLHhkW+BEz4Wl
	 JU0hItFj48/RtjInEMjBtZ7WHGn3wNvOmglm8QEGQe7u4msdxw3Zyh307C/4dK1bNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Resoduh2;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DE3606A322
	for <drbd-dev@lists.linux.dev>; Fri,  4 Dec 2026 09:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DE3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Resoduh2
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff9070f0dso798651fa.2
        for <drbd-dev@lists.linux.dev>; Fri, 04 Dec 2026 01:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376378; x=1796981178; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPCeaYI4O9sntkQD9Su3w/KHosJ+kNZApIgR6CnWolM=;
        b=Resoduh2OKGReawn1eQeTjicDz7xDUdkVXx6Tr4XlUw7H/ns6vKnKqeyJ/aN59i+3p
         nkcp8TrYVudiF4Hv9cJxdCvPt/x8sUxnRjxw5apRSXCEVYGEoEEAjhzq8OKMpv6CfL9Y
         pNH++Ir1qJIKLiASHPa1fHf927fdqt/Ved/mwpo1vIaOTf+uzsHA+ltGxv7FNhNcBg0R
         0Q9BVVzq9ZLy4lYe3CckkXbkDVVYiehrxhoJqcr9nfTIKy/SgNZycI/K7Utb4AV0n0Hj
         vAMgDV1eDcGknVjhBXJphfaCmBkTBflSBgmTVa8D2LbmKo2Y3KSugEppUmAmL3QzDCYy
         qqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376378; x=1796981178;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPCeaYI4O9sntkQD9Su3w/KHosJ+kNZApIgR6CnWolM=;
        b=m4GVfqqhh9OiLg6Vbb2QDt7/Vtres3Jz9Ondeu/ySj1xzqwU+3mJoYJX7rV4tsEGUo
         D9Ky3pgx5ADueIr9vBKhnAhfIsNbjZ4AaC2YZ3et+//2l4TImz0TdVz++1ZBdLzFar9n
         VZR9glaOb5Wxzx7tqHNZh9jT8yYbsgnEmNvc8jXbY8yd7eqguXI7AD+Doxq1LJ6LprVM
         eyjMDwdkEpn6jGwN9Ky3njQIKQZmCUVj3XJEfWwddHUnIesjM3FGh4ewe+q6e+7/XNMp
         sCLxoF6gkcsC8Cp5KKr757D+bZdz4y3t8VXI36kAuzyrKJ2BBlGytcAl+ch1UgtgMqs2
         2lUA==
X-Gm-Message-State: APuU4Z/Qknn0mkrklOQLQBqk7732V0YZRomDV81ypFZDlEZ2HXqsNPXv
	oWA0xS9EjycUyNEpuCk9ErTOAi0RqxHVfRFpPGhTwUwt1aAFojclmtu9i18YuDHr
X-Gm-Gg: AZFdTZfTMRgj4z8ew6nyO25VSHGmFlIHsAb76HLJ2jJMe/U8VzNF+lanxywsrqmoTAE
	OqW6mgtOEAcZbG9f64rGLJeQJjrwN2vqkIq0aeknzeWap14OUqpVGs3bqxp/I7BTj6Rht+3UfjT
	XlYttItGmGyVb8NGAFB7qQlw6iqJXH3EFRPufPnDae7PP1KQDbsL9v/X39Jn1sO0vwTmtFmia49
	XAqAyPfF36kaSDWLI//AV3qJuTGWqwrZeAWZ3uxwseMBE99ADKePrj+vSCiKq/+JDbRABZNy/iL
	Mv8wKrRxlrY4ibm2T1O3oqezWv94h8Kp4HgLhRUDlV4X6ABVFY/xASW9rGCwTaVNOh6KLfzbtQH
	oO156vUYZweQzO4dgOIfDV3hm+5TKGnQlZP1fxRQf73k3gBhqacnfUnP345i3dMB7ALT4K/YrFF
	T7HMcZcn//dkxAsZRRiBjN+eIkrrDEWnp2N6z4DjFpBJyx0wCIzC8HCFpFW7xT7tTOHHcjlDKAL
	LgWsXh3FONvJlEvVclHl7TISf8jQR0ph3PYzlTZkTMSLYFjbuSiwF5XO3NKGpcq6vrD4bdQHg==
X-Received: by 2002:a2e:9dd4:0:b0:3ac:ff56:d749 with SMTP id 38308e7fff4ca-3b00412004dmr3628111fa.1.1796376377409;
        Fri, 04 Dec 2026 01:26:17 -0800 (PST)
Received: from localhost ([2a03:e2c0:5acd::2])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ad673sm5460401fa.29.2026.12.04.01.26.16
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Fri, 04 Dec 2026 01:26:16 -0800 (PST)
From: Gleb Mekhrenin <mekhrenin@gmail.com>
To: drbd-dev@lists.linux.dev
Subject: [RFC PATCH] drbd: check local disk state before a no-copy upgrade
Date: Fri, 04 Dec 2026 12:26:14 +0300
Message-ID: <179637637483.76383.11733137345039467234@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

A matching data UUID can coexist with an incomplete local replica.
Keep a disk that still needs data eligible for resync. Keep a disk
with a pending attach in negotiation until its result is available.

In sanitize_state(), use the proposed local state to decide whether
the disk can become UpToDate. Route an Inconsistent disk through the
existing resync request path. In drbd_try_to_get_resynced(), skip a
no-copy decision for a disk below Outdated. This lets the worker
consider another peer. Check the local state again under the state
lock before committing a no-copy upgrade.

Signed-off-by: Gleb Mekhrenin <mekhrenin@gmail.com>
---

Notes for reviewers:

This patch applies on top of the earlier full-resync RFC:
https://lore.kernel.org/drbd-dev/179621157740.72451.1497893062903032576@gmail.com/

We built the two-patch series and unmodified b1ca386daa04 for Linux
7.0.0-38-generic with W=1 C=1. The warning counts and messages matched
after normalization of source locations.

With the series loaded, three diskful Secondary nodes copied an
immutable PostgreSQL image in sequence. Both links reached Established
with zero out-of-sync blocks. Each cold block image matched the
reference. PostgreSQL recovered on each copy. Each database passed
pg_checksums and pg_amcheck and contained the values for all 64
transactions acknowledged before the copy.

This run covered ordinary resync. It did not exercise a diskless
Primary, and the logs did not establish execution of the new NO_SYNC
guard. Separate tests of the C code checked the promotion decisions,
including a state change between source selection and commit.

One liveness question remains: after negotiation ends, does every
supported attach sequence that needs data schedule recovery? The
bounded attach model covers two peer replies under a fairness
assumption.

 drbd/drbd_receiver.c | 11 ++++++++++-
 drbd/drbd_state.c    |  8 ++++++--
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drbd/drbd_receiver.c b/drbd/drbd_receiver.c
index 61dccc5b0..6ba4c4748 100644
--- a/drbd/drbd_receiver.c
+++ b/drbd/drbd_receiver.c
@@ -10588,6 +10588,10 @@ static void drbd_try_to_get_resynced(struct drbd_device *device)
 					peer_device->disk_state[NOW], &strategy, &rule,
 					&peer_node_id);
 		drbd_info(peer_device, "strategy = %s\n", strategy_descriptor(strategy).name);
+		/* A no-copy decision cannot repair an incomplete local disk. */
+		if (strategy == NO_SYNC && device->disk_state[NOW] < D_OUTDATED)
+			continue;
+
 		if (strategy_descriptor(strategy).resync_peer_preference > best_preference) {
 			best_preference = strategy_descriptor(strategy).resync_peer_preference;
 			best_peer_device = peer_device;
@@ -10598,7 +10602,12 @@ static void drbd_try_to_get_resynced(struct drbd_device *device)
 	peer_device = best_peer_device;
 
 	if (best_strategy == NO_SYNC) {
-		change_disk_state(device, D_UP_TO_DATE, CS_VERBOSE, "get-resync", NULL);
+		unsigned long irq_flags;
+
+		begin_state_change(device->resource, &irq_flags, CS_VERBOSE | CS_LOCAL_ONLY);
+		if (device->disk_state[NOW] >= D_OUTDATED)
+			__change_disk_state(device, D_UP_TO_DATE);
+		end_state_change(device->resource, &irq_flags, "get-resync");
 	} else if (peer_device &&
 		   (!repl_is_sync_target(peer_device->repl_state[NOW]) ||
 		    test_bit(UNSTABLE_RESYNC, peer_device->flags))) {
diff --git a/drbd/drbd_state.c b/drbd/drbd_state.c
index eba8c8c4e..bc6f6be34 100644
--- a/drbd/drbd_state.c
+++ b/drbd/drbd_state.c
@@ -2958,8 +2958,12 @@ stay_negotiating:
 			if (peer_role[OLD] == R_UNKNOWN && peer_role[NEW] == R_PRIMARY &&
 			    peer_disk_state[NEW] == D_DISKLESS && disk_state[NEW] >= D_NEGOTIATING) {
 				/* Got connected to a diskless primary */
-				if (uuids_match && !is_sync_target_other_c(peer_device)) {
-					if (device->disk_state[NOW] < D_UP_TO_DATE) {
+				/* A UUID match cannot complete a partial resync. */
+				if (uuids_match && disk_state[NEW] != D_INCONSISTENT &&
+				    !is_sync_target_other_c(peer_device)) {
+					/* Wait for attach negotiation to finish. */
+					if (disk_state[NEW] != D_NEGOTIATING &&
+					    device->disk_state[NOW] < D_UP_TO_DATE) {
 						drbd_info(peer_device, "Upgrading local disk to D_UP_TO_DATE since current UUID matches.\n");
 						disk_state[NEW] = D_UP_TO_DATE;
 					}

base-commit: b1ca386daa04dbb4d4d903b6b3357cba017eb567
prerequisite-patch-id: 5d711c78ff206d17f5bcf10a0e3c8cda716bc88d
