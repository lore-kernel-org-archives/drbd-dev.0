Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022159;
	b=K7BxcxsMKRi2WCMadGyKl8kOvafqVRi79ebCLbVPJcsaL0ud0TfYuxJewI1KKrpJCl4A
	 UAIpsKUmRQZHQ/rtMLGHvnTIaFj4UqyPvKBzV+oKKxLOYVt3BhJr44nG03RGNSSxOTpHH
	 GM+a1RIL/v4Yt8F0KzDsxCrxQJACkwX10iax7ZZwMtoHquW0j5jIQ9auIwhOVMtZ5Z1ia
	 D8bGZ9nfbv4WgsTXsVIZRTLSYr2ysS/TkQm9NzLf5GtrtNU5zkAnaAKt6AuyesKAL7DKc
	 3g5kDsweMShY0hF59VyiobGb8912hSG8LyAZKXGNvninMk5rWpbdq6sKj/5D3ttwbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YQLuA3t5AS1R3nUO0R2OC/jIN4zYTKTLEJzQrOIb78o=;
	b=rilK0BjkWp6j118Iegs70AQkfnKVrfNeiY6eeoV0yYWl3fX/0426vavNDhnI+2MbpQq8
	 gUvbK3avx1fOlgr5vkxspEJ4O4Kkbczdwq6hF59LMPODMUH6oO+NcB7ETfliJokBwZ852
	 uu4RGCkV0/ZDVAvXsZNZl54D4UEd5FL+p/6ftJ3AyYbtmjxJzsM+LNLHXnadpVw61aj2Y
	 EyI/2bDrFuKPIcArhcXTMeDVb++Tg4rkMBx4ukHyWAdfMb6T6JF0JgpbqXMmwj0UQZmPC
	 8LNmvh8Pz7aioI5aKCoUH/RRHG7isti7KQbnRk4okhh8yopKZFo1OkqwLmo2/qOCQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tr+otAFd;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B315606A31C
	for <drbd-dev@lists.linux.dev>; Mon, 30 Nov 2026 07:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B315606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tr+otAFd
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so3454755b3a.0
        for <drbd-dev@lists.linux.dev>; Sun, 29 Nov 2026 23:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796022158; x=1796626958; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQLuA3t5AS1R3nUO0R2OC/jIN4zYTKTLEJzQrOIb78o=;
        b=tr+otAFd1DlCD71bln3eRz1jN6+cr6yaNQjv9J5Py8v9UpWtnOKkVyPxuLPg9H4whq
         yRrWTQmHDrr2WG64hV1OwapCHXrHiVOMuNS8/izpOdFe5hTf/vpLZERA6670R/Ut15wt
         rNjxFU1OMTpiYUI1UHW6mAUbkYWZL+DHX67VyHttSq9902FWpMgJP5NyDTKoMUI5f+WM
         MIuyZEN+fCA+Psf7yJMxLujNsK1Ytm2aGkXJEDJzUqLk2gVcoLg3ug94zbuuDdwPu7Je
         N55neaDWu5TxBuvME6Q6FX5W4IT6i5axgqwvHSRZH2YlPm0Izqk4873GUypa3+pYXEje
         p3cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022158; x=1796626958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YQLuA3t5AS1R3nUO0R2OC/jIN4zYTKTLEJzQrOIb78o=;
        b=zrgnGT2xiPBAlx32FHdqiiA+nvIXp9DSuACr+DWDrOq1vEBpqBUS5pLwMj+uBZTRfW
         ldGHPVzMdBO9uSCgH05HcWxdUDReDYfMJSclQa97k6QJOLUgfCju9/MVPIKGvO6wxxbu
         BglQSproG/btbk/WGstnlLV+PvOmemmADJnej1U2DawMKM/P6sMAV/hmO+UUY2VlprwE
         LJ7t0wS2OIkhWiGIAUXvmKFJa+vsHf9qdxOeY09eg3r4HKUd4udsYp8j2TjNqGPTIQx8
         DalVhhsttEY1GyxwUyTL+v7YJ+/AgWHeIqmd8UYxSWZHPJ9yvXPFf4bRIJNmUcl0YPaZ
         d+RA==
X-Gm-Message-State: APuU4Z+P+MKsGPa0eDvX04By9gJIV78V/TdNtJvfODojlELhOnnwCXm6
	lGdsW5uXKWyIqL6jbB1MLg3LgDgWgcDzXUJrajcxJxX+0BLuKy2skW9pglA8Hw==
X-Gm-Gg: AZFdTZdFEfEWL3sJtfNLVhw7N/IChAXKfVsjNpM9PO1ADE/F/P4kjyu08dEcU7q6ele
	Y+EPO+fzMiV7Qu421sJ5/Oc1xc3V7ep22ru9dSVJMwwQxUYSmyEqOzeqPkJx78hthS1xv0PNt4p
	h7RlFCRib+e1RlzKGjbrIDabBrExGxq6ceBNV0vzkMHY6JoorlTvIyYDbVp9gcpkGHqtvnGynep
	BACMDXOHkn1tejLDjrB9a3VSS1GIqRUGLRBzt/uzmcl/vlNNcFm9xxthkIrB+ukZkR6JN7WZNQm
	GvGnSKmPG7GpY+BnSNF95IgIAsj23oukoPZAGbohA/wXWamxDfQWVINGJNmYlh3pLi97ih45hxG
	HZgcOFIphVSTTm6mh8ET+IFLudxw0tJgOyXXknKPX9CBh0TKB27gMpLoA3SY3xoynGWLRDnakXQ
	EbV0eFzEBquJA2l6kc2IWZe0OfNXK8JuYBG0vbxsWNLP1+MFia4wmnTTOZQiTd2b7wzjD4jj/6W
	2Dv2riVLJJXz48HUN90n4Ozj9mJXYMHM897fWYDLhLKu3UGMH5rs4RN2dmYpTb86dOvvHAxwcgY
	QQ+6rAptkjtfbb9wbOTAwJ7KSqlcTnWSYR8pE0Euv/a62XBBMfiihzs=
X-Received: by 2002:a05:6a00:238b:b0:89f:521:8089 with SMTP id d2e1a72fcca58-8c87bcbcfebmr30963806b3a.19.1796022157751;
        Sun, 29 Nov 2026 23:02:37 -0800 (PST)
Received: from localhost.localdomain ([219.251.253.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ca64ec4b9esm14912370b3a.24.2026.11.29.23.02.36
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:02:37 -0800 (PST)
From: Kitae Yoo <ryugitae777@gmail.com>
To: drbd-dev@lists.linux.dev
Subject: [PATCH] drbd: drop a postponed resync start that outlived its resync
Date: Mon, 30 Nov 2026 16:02:34 +0900
Message-ID: <20261130070234.62459-1-ryugitae777@gmail.com>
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

do_start_resync() postpones itself while a previous resync is still
active and retries every HZ/10. When the start for a Behind->SyncTarget
transition is posted a second time while the resync it asked for is
already running, the second instance finds that very resync active and
keeps postponing until it ends. It then fires from Established and calls
drbd_start_resync() for a transition that has already happened.

On a 3-node setup (protocol A, on-congestion pull-ahead, one slow
link) this showed up as about 2,000 "postponing start_resync ..." lines
per run on the slow target, followed by a start from Established once
the real resync had finished.

The callers that post RS_START (resync-after-behind in receive_state(),
the Ahead->SyncSource timer in drbd_req.c, and the postpone timer
itself) all do so while the peer device is Behind or Ahead, and retries
from drbd_start_resync() set B_RS_H_DONE first. So a start that finds
the peer device in any other state, without B_RS_H_DONE, is stale: log
it and drop it.

Tested on DRBD 9.3.4 (same hunk applies to master and compiles), kernel
7.0.0-43, 3 diskful nodes, LINSTOR, 2 cycles of the workload above on
each module:

  unpatched: about 2,000 "postponing" lines per run, stale starts
             fired from Established
  patched:   0 "postponing" lines, 0 starts from Established,
             "dropping stale start_resync" 3-4 times while the real
             resync was running, every resync completed, no
             out-of-sync bits left on any Established pair

Signed-off-by: Kitae Yoo <ryugitae777@gmail.com>
---
 drbd/drbd_sender.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drbd/drbd_sender.c b/drbd/drbd_sender.c
--- a/drbd/drbd_sender.c
+++ b/drbd/drbd_sender.c
@@ -3223,6 +3223,21 @@
 
 static void do_start_resync(struct drbd_peer_device *peer_device)
 {
+	enum drbd_repl_state repl_state = peer_device->repl_state[NOW];
+
+	/* A Behind->SyncTarget or Ahead->SyncSource start can outlive the resync
+	 * it asked for: the postpone condition below is then satisfied by that
+	 * very resync until it ends, and the start fires from Established.
+	 * Retries from drbd_start_resync() (B_RS_H_DONE) may start from other
+	 * states. */
+	if (!test_bit(B_RS_H_DONE, peer_device->flags) &&
+	    repl_state != L_BEHIND && repl_state != L_AHEAD) {
+		drbd_info(peer_device, "dropping stale start_resync (%s, %lu bits)\n",
+			  drbd_repl_str(repl_state), drbd_bm_total_weight(peer_device));
+		clear_bit(AHEAD_TO_SYNC_SOURCE, peer_device->flags);
+		return;
+	}
+
 	/*
 	 * Postpone resync in any of these situations:
 	 * - There is still activity from a previous resync according to rs_pending_cnt.
