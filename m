Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022224;
	b=jcoi1M2eKnMSfyF6PrKkDTNXZQpA//Ar+cRbJzoreCDDTbrxRMfyiJcPMa1NExR/8Boc
	 X6pDTjrHtqWCzk77yBi7D57z+tN7tFzNvxuFMeudmJc0qM2Dilrhyx3BwxF4s4nAr+a2e
	 vk7M40XyBoLo4KQ7m/aVXM/MKeHHEzGG0ZzE9AIB/WfiR85YJixBAnS7bJbSsEkA6whCa
	 tXKprCGCCm3aa8sy9OxppmUUZfTeOZRaxhg/C8Tn5Ppeh5BVOVkTVWkcspKja5S7M3V7d
	 wNLbP/l6wA5JL3/cmAMrqQbHd3N6bsXYyA/ssc4/gJNb4h63Bui4DDCcftPCBC4yoTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qBgI2nezeQJPT+YN+EN0MWQXY+eXpWJmqGrBii2pF0U=;
	b=xxwHxfsjdYgjcqVMCmoe5C/FtD5EcSeGo0OxML0VwoBYXLmkGoSTaRvHS/2Ses5ZM/Pn
	 tH0ttCvkhXtpzOdiIFEjoRwG+lYMZY0vndc4w8VJd0M8qTOk1Li8dhhAzucyfMOnHxplR
	 s6WWmIRcKC9mHsr/FD2/e3o9IrQngwhM5Em/2aOrss8i2BCIgcEnV+JYEAv43qShwCqDb
	 1+8M2HvP0CjF2UhuYuwEumSVqm90t+2VE8V2M85Zo4pYRcrKBC1rAtIX38B+sgGUbYHnm
	 0yUs9k+t359yry2ir1si2yhsCAu9akIo0frDPmrdqo8QtynOZyluWcwcC9duz8aCiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdT8LZhH;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D93F606A32D
	for <drbd-dev@lists.linux.dev>; Mon, 30 Nov 2026 07:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D93F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdT8LZhH
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2efe591a1f6so31907685ad.2
        for <drbd-dev@lists.linux.dev>; Sun, 29 Nov 2026 23:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796022223; x=1796627023; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qBgI2nezeQJPT+YN+EN0MWQXY+eXpWJmqGrBii2pF0U=;
        b=AdT8LZhH6YGdg3/fzzOk/2hgQJJV79Ml8Ns0rnx02ia4ZJNDWR+5fa10iztMUPu9K5
         ENXMaFwIiOiteegc9xUYTrXLXGVFiIv0lFjsMWcDvAAgvsBXIsjlZaLjGLN+CAt7NtkG
         Sb25poN6oh9jkC8KxbPgtmN+JzH7keEVIxbYDOWEOyHmeX5Acak/On35re9nNnTYRxTk
         I5lhSJ95B9/nnwBf35gVk1m5p5lRiqW0gww0LkZv/r16dle6UHr6+qMp6y5eocH4GtqT
         K77cqP48a72vQPcRxtDieSjDDdUlc/iAi+nZGw80yTQERfhXUExoWj3yFaLSKDBrrXr7
         LKEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022223; x=1796627023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qBgI2nezeQJPT+YN+EN0MWQXY+eXpWJmqGrBii2pF0U=;
        b=pTZFykYBuAVZTIlapbINAo7jrr0lz3kyJYYyBDebAU7cL8FYFfgTpRtmLP1PwH1hQA
         fKnucm28LLbxUFpGnoFrXUaIAxTJADUW5nuV/E/vuGlHkP0IYBnk6i8TJljMT+V+AU8J
         V3irRfkP8F+95YtHwSUp6GnWS7JTavlFcz/y7Wei/zr66ELjyPIT4gzVUO3QBZjTUjFu
         zSLiG05DhOh3L/J8H6x+fYy3XP1dk6l2RQTbrOGLOKWwxo+oK/lB4+gni00TDb8yYfy5
         UkbF8/KvRd6iTna7zEvq7pBaIDbiGk6OKy5Z0S/ynLuU4D3XVj0wBGpgeopgQ3cfc0VP
         OGgg==
X-Gm-Message-State: APuU4Z+ovBfj3kuN0vIjRmP3BWjTDWyUvquag5aK/qJYHfrgGddsK2Rg
	Gu3Wig1chrb2N8ZZF509Oswmq/QTXnexFpnr5C7GPQRp9oE4UFuca3xWITjgGw==
X-Gm-Gg: AZFdTZeKYE05aVUT3Fo1k6e92G4DUQk9DFZK4z2R/cIA+/hRM/b9i43B/J2TU3Z8SFU
	9UvcEgiFItYUsAtWoBqkP+RpQdpExDIrWkQ04HZvaserX62J20YOskcfoXTch4BowiPC3C8Y5+n
	VNSmcClLR39OfgOxi4WYKzW9bIqvYwJEVqGwOrOuWxzNIYG89rw9fDuJN5D/I5BeAk4GDEREO2o
	KjfzMomQnVlANtl2mQUgfcBpchCeK7gnzDZPuKx+rpLq83wufnSCpqaLfUrYj+vc/QnYE8RaC0+
	2wfKUQUODbBuidcg1DEIJQPXD98uFfCxOnWOn6uSrib2tegMoozRQ8NTpYtRXnSFP6Oo9WgKmpn
	vBVGqZNhSdN0nRBlX87IS9WNXT82lGJzSpp7Rd+HvZ7P+du3IuFoeFfNIrOOEi5JKPSSgKtmhhP
	hz1DEouONVD7HnAtXocKH+QYhDg2zYpVFdAUNTgMvjvgDNGKWcTXyYN8CRJYW7A1PulvU1MccMM
	zIUMIoXriZ6E9ejvrRLw/1mWy8WMnMCUOjeMPgoEseAZPd/BWLbCKq8//QwGVXK79qJkCtHsala
	oXIb97bqF7pwmUPYYs0W3RuVinFGiPGuf9C21tkgons7FOXCvux0Pzo=
X-Received: by 2002:a17:903:8cc:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f03f156deamr323258315ad.9.1796022222610;
        Sun, 29 Nov 2026 23:03:42 -0800 (PST)
Received: from localhost.localdomain ([219.251.253.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm118886625ad.37.2026.11.29.23.03.41
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:03:42 -0800 (PST)
From: Kitae Yoo <ryugitae777@gmail.com>
To: drbd-dev@lists.linux.dev
Subject: [RFC PATCH] drbd: re-announce peers-in-sync when an absent peer returns
Date: Mon, 30 Nov 2026 16:03:39 +0900
Message-ID: <20261130070339.62536-1-ryugitae777@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A resync target marks the blocks it receives out of sync towards all
its other peers (drbd_set_all_out_of_sync()). Those placeholder bits
are retired only by a P_PEERS_IN_SYNC from the resync source that
names the other peer, and the source names a peer only if
bits_in_sync() holds, which needs the peer to be connected right now.
If the source's link to that peer is down while the resync runs,
nothing names it later, and the bits stay on an Established, UpToDate
pair until that pair reconnects (the handshake then drops them with
"no-sync by rule=reconnected").

The data is not at risk: online verify finds no differences. But the
out-of-sync count is wrong for as long as the pair stays connected,
which is what monitoring and tools read.

Reproduction, 3 diskful nodes A, B, C, 10G volume, quorum off, one run
is enough:

  1. C disconnects from A and B
  2. A primary, writes 512M (dd oflag=direct), secondary
  3. A disconnects B
  4. C connects B, pause-sync on C towards B
  5. C connects A (C becomes SyncTarget of A; towards B it stays
     PausedSyncT, by dependency after step 6)
  6. resume-sync on C towards B
  7. when A->C finishes, the PausedSyncT towards B is cancelled with
     its bits left (__cancel_other_resyncs())
  8. A connects B (no-sync, both UpToDate)

Result: all three UpToDate and Established, but C->B shows 524288 KiB
out of sync and B->C 256768 KiB, and they stay there.

This patch lets the source remember, per resync target, the peers it
had to leave out because they were not connected, and the range it
was announcing. When one of them becomes Established again,
w_after_state_change() runs the same in-sync announcement again over
that range for each such target. update_peers_for_interval() checks
the bitmaps again at that point, under the same interval lock and AL
check, so a range written while the peer was away is not named. The
record is in memory only and is dropped when the target disconnects.

Results on DRBD 9.3.4 (the patch applies to master and the changed
files compile there), kernel 7.0.0-43, LINSTOR:

  reproduction above:  C->B 524288 KiB -> 0, B->C 256768 KiB -> 0,
                       no additional resync; both sources logged the
                       re-announcement
  A writes 64M while B is isolated from A and C, inside and outside
  the re-announced range, then A and B reconnect: only the 64M is
  resynced, then the re-announcement runs; online verify C-B and A-B
  finds no differences in both cases
  regression run with the pull-ahead workload (2 cycles): no bits left

Known limits:
  - the record does not survive a restart of the source; the bits then
    stay until the next reconnect, as today
  - one min..max range per target; a wide range only costs extra
    bitmap checks
  - tested with 3 diskful nodes only

Questions:
  1. Is w_after_state_change() the right place, or would you rather
     hook this into the handshake path?
  2. Should the source track this at all, or should the holder of the
     placeholder bits ask for a re-announcement (that would need a new
     packet but survives a restart of the source)?

Signed-off-by: Kitae Yoo <ryugitae777@gmail.com>
---
 drbd/drbd_int.h      |  7 ++++++
 drbd/drbd_receiver.c | 56 +++++++++++++++++++++++++++++++++++++++++++-
 drbd/drbd_state.c    |  7 ++++++
 3 files changed, 69 insertions(+), 1 deletion(-)

diff --git a/drbd/drbd_int.h b/drbd/drbd_int.h
--- a/drbd/drbd_int.h
+++ b/drbd/drbd_int.h
@@ -1695,6 +1695,12 @@
 	enum drbd_disk_state resync_finished_pdsk; /* Finished while starting resync */
 	int resync_again; /* decided to resync again while resync running */
 	sector_t last_in_sync_end; /* sector after end of last completed resync request */
+	/* Peers that were away when we told this peer which of its bits were in
+	 * sync, and the range we told it about. When one of them is back and
+	 * Established, we tell this peer again: its bits towards that peer may
+	 * be placeholders only we can retire. Resource worker only. */
+	u64 revouch_mask;
+	sector_t revouch_start, revouch_end;
 	unsigned long resync_next_bit; /* bitmap bit to search from for next resync request */
 	unsigned long last_resync_pass_bits; /* bitmap weight at end of previous pass */
 
@@ -2865,6 +2871,7 @@
 };
 
 
+void drbd_revouch_for_returned_peer(struct drbd_peer_device *returned);
 void drbd_queue_update_peers(struct drbd_peer_device *peer_device,
 			     sector_t sector_start, sector_t sector_end);
 int drbd_issue_discard_or_zero_out(struct drbd_device *device, sector_t start,
diff --git a/drbd/drbd_receiver.c b/drbd/drbd_receiver.c
--- a/drbd/drbd_receiver.c
+++ b/drbd/drbd_receiver.c
@@ -2804,8 +2804,23 @@
 		if (p == peer_device)
 			continue;
 
-		if (bits_in_sync(p, interval->sector, sector_end))
+		if (bits_in_sync(p, interval->sector, sector_end)) {
 			mask |= NODE_MASK(p->node_id);
+		} else if (p->connection->cstate[NOW] < C_CONNECTED) {
+			/* We cannot speak for an absent peer now; remember to
+			 * once it is back. */
+			if (!peer_device->revouch_mask) {
+				peer_device->revouch_start = interval->sector;
+				peer_device->revouch_end = sector_end;
+			} else {
+				peer_device->revouch_start = min(peer_device->revouch_start, interval->sector);
+				peer_device->revouch_end = max(peer_device->revouch_end, sector_end);
+			}
+			if (!(peer_device->revouch_mask & NODE_MASK(p->node_id)))
+				drbd_info(peer_device, "peer %d absent, will re-announce in-sync when it is back\n",
+					  p->node_id);
+			peer_device->revouch_mask |= NODE_MASK(p->node_id);
+		}
 	}
 
 	for_each_peer_device_ref(p, im, device) {
@@ -2879,6 +2894,45 @@
 	}
 
 	put_ldev(device);
+}
+
+/*
+ * A peer is Established again. Placeholder bits that a resync target set
+ * towards it while it was away are retired only by P_PEERS_IN_SYNC from the
+ * resync source naming it, and the source left it out then (bits_in_sync()
+ * needs the peer connected). Now it can be named: re-run the in-sync
+ * announcement over the range we covered. update_peers_for_interval() checks
+ * the bits again, so blocks written while the peer was away are not named.
+ * Called from w_after_state_change(), on the resource worker.
+ */
+void drbd_revouch_for_returned_peer(struct drbd_peer_device *returned)
+{
+	struct drbd_device *device = returned->device;
+	u64 m = NODE_MASK(returned->node_id);
+	struct drbd_peer_device *q;
+	u64 im;
+
+	if (returned->repl_state[NOW] != L_ESTABLISHED ||
+	    device->disk_state[NOW] != D_UP_TO_DATE)
+		return;
+
+	for_each_peer_device_ref(q, im, device) {
+		sector_t start, end;
+
+		if (q == returned || !(q->revouch_mask & m))
+			continue;
+		q->revouch_mask &= ~m;
+		start = q->revouch_start;
+		end = q->revouch_end;
+		if (q->repl_state[NOW] != L_ESTABLISHED ||
+		    q->disk_state[NOW] != D_UP_TO_DATE ||
+		    q->connection->agreed_pro_version < 110)
+			continue;
+		drbd_info(q, "re-announcing in-sync %llu..%llu, peer %d is back\n",
+			  (unsigned long long)start, (unsigned long long)end,
+			  returned->node_id);
+		update_peers_for_range(q, start, end);
+	}
 }
 
 static int w_update_peers(struct drbd_work *w, int unused)
diff --git a/drbd/drbd_state.c b/drbd/drbd_state.c
--- a/drbd/drbd_state.c
+++ b/drbd/drbd_state.c
@@ -5163,6 +5163,13 @@
 			if (repl_state[OLD] == L_OFF && repl_state[NEW] >= L_ESTABLISHED)
 				send_state = true;
 
+			/* A peer is Established and in sync again: name it to the
+			 * peers we left it out for. A peer gone forgets that. */
+			if (repl_state[OLD] != L_ESTABLISHED && repl_state[NEW] == L_ESTABLISHED)
+				drbd_revouch_for_returned_peer(peer_device);
+			if (repl_state[NEW] == L_OFF)
+				peer_device->revouch_mask = 0;
+
 			if (repl_state[OLD] != L_AHEAD && repl_state[NEW] == L_AHEAD)
 				send_state = true;
 
