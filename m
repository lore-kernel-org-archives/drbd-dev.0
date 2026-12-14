Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239196;
	b=CJN+mkNEuauteXqHvYVvESGWIYx3wTlcTgGvcLeoSJAbVNndHZhBjxEL4xROUZaxqhAd
	 RxyFUFN6N8D/M93dF437tMo+N6YadY3brTD9touOE3jOlJOrPjgioQsfNMsXJAZU5xtQM
	 qaDPrUVy3KzNP7bxIAfB3P0ezyjg0o18qonomNgpFc8eN9eIp0418rLdzzUIPKR81AyUE
	 dATLhO15BSHL0oqEvTbqKDoyt9IdVdYfugdLyxuRBg9MCzMMq1tj2H2JCH1th2Vf+mYCj
	 TjJnuTDJVs6cmx7Hy2cpyVHLk2eweMBfGAJoKT1gGpD2dleEtO2vIPXR3vAnZAkMIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p8G0c2Ye6ioKSni6jAOYxQXlxzyaLqeoXFxldCpHgdk=;
	b=IYErB+5Vmdz509s30DSZvnf5Uw9U7IUrzwk0vjUcEwPOkhBL8H1UbQ9jZqNiz+emhFEu
	 a0gK5VJIrP0GLw5qywCmknc1Ajl/7Qc84XKQMzy8W7+J5cfGZKNFjr8E3BlXMStfjBHV5
	 xMlgh6wnFJf+SXjL0hA7ZeT2COLebL3jzDC6efO9p2X/Sv5+66E/8NwTWX8meCrMaSgKz
	 c+ooRF1Pd3zdsAKridEsySt5PU52MDDPXByEgjfJAi//+Lo8ohPtGkUlM23j3k6WRj5rd
	 4ymYVwiz67XU1R+kNyovUyGUOMZJX23XxNfpSoGJhVjJw0C8yqxsJO4istHGkgMZGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hidora.io;
	spf=pass smtp.mailfrom=hidora.io;
	dkim=pass header.d=hidora.io header.i=@hidora.io header.a=rsa-sha256 header.s=google header.b=WNA3n46y;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80385606A327
	for <drbd-dev@lists.linux.dev>; Mon, 14 Dec 2026 09:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80385606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hidora.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hidora.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hidora.io header.i=@hidora.io header.a=rsa-sha256 header.s=google header.b=WNA3n46y
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so21463385e9.3
        for <drbd-dev@lists.linux.dev>; Mon, 14 Dec 2026 01:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hidora.io; s=google; t=1797239195; x=1797843995; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8G0c2Ye6ioKSni6jAOYxQXlxzyaLqeoXFxldCpHgdk=;
        b=WNA3n46y4gATE5ZujhvB/iTUx53bi3oiISFZz74G9DSMhdpu0UBrrf2wfvDXOg6lkz
         er7orT/A1Oru2hWXffAIqapKN8leqp4zzBEFXMNI180/chTBGiXo9xZUuZpM5nEi2KaV
         PbMCLRzEf+C5nU1PImOODJA0zF1ejtTQik2MXDef4nI/7QmIroarFMc6pcfUHV1m9+Tt
         7tGxYC+iD2k1hlp43QQXbNbitd+IH0EcMrHrqEwyWhparBcG4eSWBq/Y8VRO9LjwDTe4
         rhwg9WCZRqqJ2ic5/WcBUAVP5IzZzrEPJZ4ePsHgEI2SAgIqtQ2s/dBHh/GwsiyiD36L
         KdTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239195; x=1797843995;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p8G0c2Ye6ioKSni6jAOYxQXlxzyaLqeoXFxldCpHgdk=;
        b=Lqn3gqabYypxCQcidlcRejXQ/R8XnSS45lidW1y04NT9rd3h+t0ZGeuq3Pg2W0jNlj
         KsYh3B6cUwnCsNA5eA6dBXXL2D/39KslJvHb34uFA2K2iik0x1MzbwnAgCB+HxViyHo7
         vlvKGs9F7EfVjaJnwj/VXEOLmJ2hdSrnN3I9kg29tQ3whdrEw+jfmEiEbDI0NTaMQ6wl
         4Qaayi29+ZECg0b6g7x/HW4/Qd/XLCJicvl/XNo6PyBcIu3WZDrucS8PtM/IKE3/+K2F
         d2xgwdeKR5eRvRD6cUDePUtT9vvPQ10KEQeE/Mvlqm84eRTk3BPMCPyjQO/JrvPhWmGq
         Fwfg==
X-Gm-Message-State: APuU4Z/Dmzo+pIPrddtB/UJj2+60xMmj3v8T/ec1K4IuBNjl50Km+mtz
	sRQ4YvMuqZkrwmBeSvDb0j4Arg9DaeATey0Rwy0pZsojjRyfccn12Jtko9SeQBqDDtCT5140IGq
	JrbXTQmA=
X-Gm-Gg: AZFdTZf6ydriTDrXOgiFhIqiuApx3H9NPPV8QKHA8vw3s2ugUNnWmh0wBQuOTK1s4nO
	37QxhRxt5uSVWXUW/3Jai4Nd7G6xP0Y44VTIy7hDEnENq2Ro3vXgKAKXTR46E60drxq3JB4iPgc
	tZG+g0ZiGv9aObDY28mCLPbFTL9asv4Abhy27IjOqhGmGl85vdaHyCUKVE4WdSM4Ei8iKMDxVWw
	uDePHnvUe2Z4KJkWZRTifDG/DxBGMSEGP2I7leIWN1VEQCtUFp+d0GYI8gLWR4bfclcbUERhL0W
	8J+FJ6UzXtiWrBxnO5aNFCk/5aJu98JtQs9LmYzPa0PXQ/CtaX2M1yN6TySgTCuz3oTj5erZcwB
	G3lWfJYsTAWzmEoSIFXNF8uXDm01+phw1UpnvPlICnPR3xNb4whWBZWON1ePJQGspZX0l9J4lIu
	xJlI/7C8cxPELowxodaKtd93Of6EgK3A26AixxRMVGUTYZZ/pGeAIRcqRz2mkbYIbwlodCpJsCp
	QG5C55MMyXG+J/iyokhAr6brMkPd4gJ/OFUOwdU4EoObkazlyN4OqC79Tka3oKMzA8r0p0ssS2m
	BE3sGNAbfUKbcEivgLLU6OCGFOcc/aOAgWujx4GndV9MK7n2uBMJKQ6X3PzxPmbhrYdFza23Q7w
	LDxLY+jVEN66evw==
X-Received: by 2002:a05:600c:1d01:b0:4bc:2f03:544 with SMTP id 5b1f17b1804b1-4bc3681ea68mr105773925e9.2.1797239193540;
        Mon, 14 Dec 2026 01:06:33 -0800 (PST)
Received: from macbook-pro-de-mattia.home ([2a02:21b4:3403:b800:4082:a7b1:ea6:bf2c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm297202615e9.3.2026.12.14.01.06.33
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:06:33 -0800 (PST)
From: Mattia Eleuteri <mattia@hidora.io>
To: drbd-dev@lists.linux.dev
Subject: [PATCH] drbd: hold completion for an unconfirmed generation only on a pending write
Date: Mon, 14 Dec 2026 10:06:30 +0100
Message-ID: <20261214090631.17054-1-mattia@hidora.io>
X-Mailer: git-send-email 2.54.0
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

A protocol A write is completed as soon as the sender hands it to the
network (HANDED_OVER_TO_NETWORK clears RQ_NET_PENDING). drbd_send_dblock()
still asks for a write ack when the peer is in a resync state
(DP_MAY_SET_IN_SYNC implies DP_SEND_WRITE_ACK), so a P_WRITE_ACK or
P_WRITE_ACK_IN_SYNC can arrive for a request that has already been
completed to the upper layers.

ack_common used to be a no-op for such a late ack. Since
confirm-before-complete, if the data generation is UNCONFIRMED at that
moment, it sets RQ_COMPLETION_SUSP | RQ_UNCONF_GEN. That takes a
completion_ref (0 -> 1) on a completed request. NEW_UUID_CONFIRMED then
drops it (1 -> 0) and drbd_req_put_completion_ref() completes the request
a second time:

  drbd_req_complete: Logic BUG, master_bio == NULL!

and puts the done_ref of the completion a second time. done_ref reaches 0
while another peer still waits for its barrier ack:

  drbd_req_done: Logic BUG rq_state: (0:8916000, 0:858), completion_ref = 0

drbd_req_done() returns before it removes the request from
device->requests. When the remaining barrier ack arrives, done_ref
underflows (refcount_t: underflow; use-after-free, from got_BarrierAck ->
tl_release), the request is freed, and its interval stays in the tree.
The next conflict lookup dereferences freed memory:

  general protection fault ... RIP: drbd_find_overlap+0x41
  drbd_find_conflict <- receive_Data <- drbd_receiver

Seen on 9.3.5 (Primary that had just attached a disk, SyncTarget of three
peers, protocol A, on-no-quorum suspend-io, connection loss of one peer
rotating the generation). The window is the few milliseconds between
"sending new current UUID" and "rotated data generation confirmed".
It needs the peer's ack to arrive after the local write completed, so
it shows up with inter-site latency: reproduced on a 3-node test setup
with 5 ms of added latency on the Primary, at the first generation
rotation; never seen in 128 cycles without the latency. With this patch
applied, 7 rotations under the same conditions with no Logic BUG.

Fix this by holding completion only when the ack releases the write,
that is when RQ_NET_PENDING is still set towards this peer. A late ack
for a write that is no longer pending only records RQ_NET_OK, as before
confirm-before-complete.

The flag is tested under rq_lock in mod_rq_state() so that it cannot race
with HANDED_OVER_TO_NETWORK on the sender.

Fixes: 07e907d8 ("drbd: confirm-before-complete: hold writes in an unconfirmed generation")
Signed-off-by: Mattia Eleuteri <mattia@hidora.io>
---
Reproducer, traces and analysis: https://github.com/LINBIT/drbd/issues/173

diff --git a/drbd/drbd_req.c b/drbd/drbd_req.c
index ce180958..ff15039b 100644
--- a/drbd/drbd_req.c
+++ b/drbd/drbd_req.c
@@ -981,6 +981,15 @@ static void mod_rq_state(struct drbd_request *req, struct bio_and_error *m,
 	/* apply */
 	spin_lock(&req->rq_lock); /* local IRQ already disabled */
 
+	/* Confirm-before-complete: a completion hold (RQ_UNCONF_GEN) is only
+	 * valid in exchange for the RQ_NET_PENDING it clears. A late ack for a
+	 * write that is no longer pending (protocol A write acked because the
+	 * peer is in resync) must not re-arm completion of a completed request.
+	 */
+	if ((set_local & RQ_UNCONF_GEN) && idx != -1 &&
+	    !(req->net_rq_state[idx] & RQ_NET_PENDING))
+		set_local &= ~(RQ_COMPLETION_SUSP | RQ_UNCONF_GEN);
+
 	old_local = req->local_rq_state;
 	req->local_rq_state &= ~clear_local;
 	req->local_rq_state |= set_local;
