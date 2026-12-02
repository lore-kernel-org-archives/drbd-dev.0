Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211581;
	b=iHptS3RLFPminzIAyr2WkXtDRtvpF82yuQ9ng/0ICawlrb5ZWiSljouYAL5EibTOM0EK
	 uL+E/kpVHL9rGp+1TLIS2i3h+zHW5HgwUsr2hVeLCRZGLIlh1vvMm9jOG2Em5b9sdr2Rr
	 mX0aOL8y4WlsnAW9mWAx/QmKCuisWrFh6mrDN/1DHn+gwFgNwpVyr4TNUSe3ZnF5nXTsK
	 PayuKL5G62Du+bV7EmGe/ce64y126Qn0d3oURda1P1LjW8c7gsWI6tOOeSthVPFWKB4n+
	 bKD+wNN6if9PvHZg8g/I6LRsvxojDvKCsc4Lftpcrs4UM4n4l3CrBxlgSmh2m+YRL5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hgEC4kWRvZlZG79DdMjHcPoTs4SVtYdNs7x9JLvbURs=;
	b=AHS2nf3wQm4Qr6S6TDhX1wF5iZSe0wfYm7yfAvv7vFy+ta/q2/sHFOzejPaMkxCOp3sW
	 Z7MyEMPQWoARuY/mruHRur9eeaA5cmYMq9sVu0oW97kPhCce5XeQQZBJaslkAzr0h2sky
	 kAMAgRu4S7im4r5dCj6yNw5c+MlhIL+2CLrg8xPNKvzNj2CpZV02aEPWIWP92D5ESB04k
	 x9vDYtfVi3cBTnMLPYgNpue35OmA1RyrHicEjyAytlTOb4GhiWSNmMBXlZITEEK/BuB5H
	 7COt4PGH4suar+IHHF8vQcym+aurztDa/vYQ1xiMPWQrzHRYVFTz66MD8QEZSmjfdCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbExh6Z1;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5343A606A323
	for <drbd-dev@lists.linux.dev>; Wed,  2 Dec 2026 11:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5343A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbExh6Z1
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ab30d04674so12699241fa.2
        for <drbd-dev@lists.linux.dev>; Wed, 02 Dec 2026 03:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211579; x=1796816379; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgEC4kWRvZlZG79DdMjHcPoTs4SVtYdNs7x9JLvbURs=;
        b=BbExh6Z1Lrt7FV/m0hiGTnE6dFSvh82Kdqx30ZFd57srqVKNXmTOMow6/OBuzj816b
         vimWCa/ne8VxYnWoLphmSKSWaF6QLmQS3o6pdhW6SM6nUi2OmLBgc0LUnCdbEisiK5eV
         vxJHDJ0FShow7aIiUPnvvuZGPQcmksc2ccaL3TjU7kCzBUxXht6DHG+pDABjPGrk83nq
         KN1zVkBeRC4Hx3XpAGomJ6GjCihFv3uANMrb3E1L+X0g59PfGN9qTN6PPy7Csdv26fc4
         Bm8OnlTk9Sv5gcxoWt4CZ7asNUoZWTn1KVQEyTPti5CQ1FXjKpQbzvbrP9zAkhKqh/pP
         K/6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211579; x=1796816379;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgEC4kWRvZlZG79DdMjHcPoTs4SVtYdNs7x9JLvbURs=;
        b=blfM4qeAlYGWg4ZJzGgNZSVxZc8vOaKCWaPz5OIOFa2BY8rbM/J24Ui0k4eI4knomb
         x0AL4fLSkIEBZdOS7ZEnmX0CoOBkn+nmJulI1hWYXa2prrVEs7W6JXSGMd38RB8VLrio
         180vVlBL+/9+Tz07fhliGzxGTx5xi/Y3sCG1i2LCYCVgkOQhfOTbEw8o56GSPGWH8EuJ
         dbVCeLrDSH4Uy50t5ZJunkK6//qNckn2hQbdssc3HjiKTP4tKAcHFcfuBZVDSwmBOarc
         fAgdnyx/IlAyxxP6FTA7u9ZAQOz470XFB5FWqFCvKwLF0CpQV/jqjiq9hZmgxgh5GlA8
         iqbg==
X-Gm-Message-State: APuU4Z95C7qWEJlbsRycTE3N/KkBFyi7m9mqL+lFKfHE0lOiYATNo/Sb
	kQqiWP/Eh5rWTP+UqHRyiVPs+vHQ3AG0/dNu23wWiep3igz4jP5PzYYI62QVcoYx0P32VQ==
X-Gm-Gg: AZFdTZcPcy5qzUog99M3YFDtr1VmYn+uGjIIPnnPCGEl0jZ+adDGPU+AzJUaMy9AxGM
	1cRacVPVCBcOGELocK4mvDeHXBklV3Z7btnJJ48H4kTErsTwY6FOmT6Pz+OxyNzmuHW/yCT0Yge
	srgv3KvxpuuiSdmGv0nFPhDJs4tDVxxClRkEsviqQDm1OYZgunt2ZuuW4cfG/rHeIGjXeCAjR+p
	NOcXwOstNNvWgpFV1Z/157+s5Mcrk+o85UwpTIBxcgZ3nXR3ttQIkZdo7HHmcLw78FEH7bjTBgj
	P9c8qeWB03/A7EsVUNe106sWheHY6MOvEXLr6p7dZ22BEg41KaWFWXe0RrjeRuCN2BMVcwmqYgQ
	ZaYrZtJn8ayhdAtEWlgD8abMjVHSGNSHjRL8fqdo4FCJF4Xeaj9rSlHfJa/5hMBshwqgktZ6mDG
	W33zf8dvULFrA1vdUfpLFlACEGjYxrLFqh4GYf4lDltGIwm4hSsAyzWmzbHD+bJq60A5O5gLRWo
	CoIa0itqjz50Ul0w8vHxqtnAMAaNUGqRDjOkchzbKweZq4X8trZ5QmaG1pXFJAkXlLxEhNKWQ==
X-Received: by 2002:a05:651c:a110:20b0:3ab:1d67:caf with SMTP id 38308e7fff4ca-3ae7f7d1d48mr101065871fa.0.1796211579319;
        Wed, 02 Dec 2026 03:39:39 -0800 (PST)
Received: from localhost ([2a03:e2c0:5acd::2])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8052992esm96674301fa.24.2026.12.02.03.39.38
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:39:38 -0800 (PST)
From: Gleb Mekhrenin <mekhrenin@gmail.com>
To: drbd-dev@lists.linux.dev
Subject: [RFC PATCH] drbd: full resync for an Inconsistent SyncTarget on
 bitmap-peer-other
Date: Wed, 02 Dec 2026 14:39:37 +0300
Message-ID: <179621157740.72451.1497893062903032576@gmail.com>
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

A SyncTarget that is still Inconsistent takes the current UUID of its
sync source when the resync starts. If the source then loses the Primary
and the target first handshakes with a third diskful peer,
drbd_uuid_compare() can match that adopted UUID with
RULE_BITMAP_PEER_OTHER and return SYNC_TARGET_CLEAR_BITMAP.
bitmap_mod_after_handshake() then clears the bitmap slot of the new peer
and merges only the bitmap that the peer has relative to the old sync
source.

The bits that the target still needs from the old sync source are not in
that bitmap. When DRBD aborts the old resync ("My sync source became a
weak node, aborting resync!"), nothing resyncs these blocks, and the
target becomes UpToDate after the resync from the third peer. Reads from
the target then return stale data, and out-of-sync stays set between two
UpToDate peers.

If MDF_CONSISTENT is not set when SYNC_TARGET_CLEAR_BITMAP is chosen,
set all bits in the slot of the new peer. None of our own slots is known
to hold all blocks that the unfinished resync still owes us, and the
state of the other connections can change at any time. The cost is a
full resync in this case. The meta data flag is used because the disk
state is still D_NEGOTIATING during attach.

Reproduced with 3 diskful nodes and 1 diskless Primary on DRBD 9.3.5 and
on 2b111550212c: without this change 4 of 4 runs left about 35000 of
40000 4 KiB blocks stale on the target. With this change the new branch
ran in 2 of 5 runs of the same sequence, and all 5 runs verified all
blocks on all backing devices and through the Primary.

Signed-off-by: Gleb Mekhrenin <mekhrenin@gmail.com>
---

Notes (not for the commit message):

Symptom

On one of our production clusters (Talos Linux, LINSTOR through Piraeus,
DRBD 9.3.2) we found two UpToDate peers of one volume with 888 KiB
out-of-sync between them. The state stayed for about three days and
started when a move of the diskless Primary interrupted a resync.
We recreated that replica and could not prove whether it held stale data.

In a Talos lab (DRBD 9.3.2 and 9.3.5, LINSTOR) we reproduced the end
state with PostgreSQL: one replica became UpToDate with stale heap, index
and TOAST blocks, and PostgreSQL on a copy of it failed with
"PANIC: could not locate a valid checkpoint". On 9.3.5 the pair showed
Established, UpToDate and 354696 KiB out-of-sync.

Without LINSTOR, on plain Linux, the kernel log of the target T shows:

  uuid_compare()=target-clear-bitmap by rule=bitmap-peer-other
  Resync source provides bitmap (node_id=0)
  Began resync as PausedSyncT (will sync ~21 MB)
  My sync source became a weak node, aborting resync!
  repl( PausedSyncT -> Established ) [abort-resync]
  disk( Inconsistent -> UpToDate ) [resync-finished]

Sequence

4 VMs, Ubuntu 26.04, kernel 7.0.0, drbd-utils 9.34.3 (54d5a64e).
Node-id 0..2 diskful (A, T, C), node-id 3 diskless Primary (P).
Protocol C, quorum majority, connection-mesh, internal meta data.

1. P writes generation 1 of 40000 4 KiB blocks. Each block carries
   a generation tag and a SHA-256.
2. Disconnect T from all peers. P writes generation 2.
3. Lower the resync rate between A and T. Connect T to A only. A becomes
   SyncSource of T, and T takes the current UUID of A.
4. P writes generation 3 and keeps a writer running.
5. Drop the traffic between A and P for 24 s while A is SyncSource of T.
   A becomes Outdated. P and C move to a new current UUID.
6. Connect T to C and wait for Connected. Then connect T to P.

Result without the patch: 4 of 4 runs failed (9.3.5 twice, 2b111550212c
twice). About 35000 of 40000 blocks on the backing device of T held
generation 1. Reads of /dev/drbd0 on P returned about 11750 blocks of
generation 1. With the patch, the full-resync branch ran in 2 of 5 runs
of this sequence. In the other 3 runs the timing did not reach it. In
all 5 runs, every block verified on every backing device and through P.
A run with the old connect order and a control run without the cut also
passed, and the new branch did not run in them. If T connects to P
before C, 9.3.5 does "resync-again" and the bug does not show.

Reproducer

The scripts run the steps above through ssh and drbdsetup and verify
every block at the end:
https://gist.github.com/CBEPX/aebf8df0fbf69c8a8f4a782ed1e7bd6d

Workaround

None known. We detect the state with an alert on two UpToDate peers whose
out-of-sync does not decrease for 15 minutes, and we recreate the replica
that was SyncTarget.

Tests of the patch

- checkpatch.pl from v7.0 through misc/checkpatch.sh commits: 0 errors,
  0 warnings. --strict on the patch: no findings.
- W=1 C=1 build with sparse v0.6.5-rc1-94-g0d159c10 against kernel
  7.0.0: the same diagnostics as 2b111550212c, no new ones.
- Not tested: LINSTOR or Talos with this patch, and DAX/PMEM.
- Earlier versions did not set all bits. They ORed own bitmap slots into
  the slot of the new peer: first the slot of the node named in the
  handshake plus the slots of SyncTarget connections, then all own
  slots. Both passed the same sequence. Review found cases that they do
  not cover: the connection state can change between the UUID compare
  and the bitmap update, a slot can be freed by forget-peer, and the
  slot of the new peer can itself hold bits of a PausedSyncT connection
  before it is cleared. We could not show that a union of slots covers
  the unfinished resync, so this version does a full resync. If you know
  an invariant that makes a union safe, a smaller resync is possible.

Open questions

- Should this be decided earlier, in drbd_uuid_compare(), so that
  RULE_BITMAP_PEER_OTHER is not taken while the local meta data is not
  consistent?
- After the abort, the out-of-sync bits between T and A stay set, as in
  GitHub issue #169. e8f97cc does not seem to reach the abort-resync path.
- drbd_bm_set_many_bits(), like the other users of __bm_op(), returns
  early when bm_pages is NULL. That seems to be the case for a bitmap on
  DAX/PMEM. If so, this patch and the existing "Setting all bitmap bits"
  path in SYNC_SOURCE_COPY_BITMAP do not set bits there. We did not test
  DAX.

 drbd/drbd_receiver.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drbd/drbd_receiver.c b/drbd/drbd_receiver.c
index a60031014..edcbd8e0d 100644
--- a/drbd/drbd_receiver.c
+++ b/drbd/drbd_receiver.c
@@ -6756,6 +6756,18 @@ static int bitmap_mod_after_handshake(struct drbd_peer_device *peer_device, enum
 			return -ECONNABORTED;
 		drbd_bm_slot_lock(peer_device, "bm_clear_many_bits sync_handshake", BM_LOCK_BULK);
 		drbd_bm_clear_many_bits(peer_device, 0, -1UL);
+		/* While our data is not consistent, the rule matched a current UUID
+		 * that we took from the source of an unfinished resync.  The peer
+		 * only sends its bits relative to node peer_node_id, and none of our
+		 * slots is known to hold all blocks that the unfinished resync still
+		 * owes us.  Resync everything, or we become UpToDate with stale
+		 * blocks.  Decide on the meta data flag: during attach the disk is
+		 * still D_NEGOTIATING.
+		 */
+		if (!drbd_md_test_flag(device->ldev, MDF_CONSISTENT)) {
+			drbd_info(peer_device, "Inconsistent, full resync\n");
+			drbd_bm_set_many_bits(peer_device, 0, -1UL);
+		}
 		drbd_bm_write(device, NULL);
 		drbd_bm_slot_unlock(peer_device);
 		drbd_resume_io(device);
-- 
2.54.0 (Apple Git-157)

