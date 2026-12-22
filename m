Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915798;
	b=aKIwPFS3EUNJd2ApyyiNo/jJU4HYVWi5tiVLgIIyDXmMtI4gVRXF2gmrpu04nc4md2yz
	 vFu0m34JLLa/shdD14zHftlT/5DA+amF8GCjpytb4X9/7ucdUbP7+95GCv6fqA/RyV+Yf
	 iyvwsJxgfdNm6cKimh1XjChXM363a9M3px4MIehNuE8j+3svg3V1wI2HYyA/mxeZ6wn6D
	 bMtuA8ckQVdxEAEN/npqA1/ahcUYmRYco12nKLxabnsvUGBAOsAecjW9P3MTBi63ROVJ2
	 uBljfSz41f7DZfXbca9bjshWPvTCkA0F6mbflYo6avg8zyiGb0KhTKDlsVnF4o2RUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NTjcc1E61tXsbqnojQWd/+xyFP091ionGuVUijv0Mgw=;
	b=zL92MByor6XAQelq18aaJecEjsAOkPhJLaaIbeFw0pIGnfguzjMsky3J6RlvZuD5GmAk
	 bN0k5LunmSR4DMpxuwOBSjzlZA0nC13eNRwXG1fC3/h6PkBXukgj243c9E4QyxQwCpjyA
	 gRArnRQpsQ9CquA9k7/HmNcJpljnFbzPRdnwOi8VCE2LLUYiKWCcIB5lASE56kKCtjcUR
	 8dtEDvJfodjBgbjulLTmAlFEbcQwg3rOfVZGBCLdMtK0I7Hz5MoEHz3c2VEgP8ygge2Cj
	 WZkrIAcNFrIiWD9cFOxd7z6V2SCJLmAmzGSR4m1cBCwt3m9uzV5fAJ9Ru5qk0M0LjFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4sUuFKB;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850ED606A31A
	for <drbd-dev@lists.linux.dev>; Tue, 22 Dec 2026 05:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4sUuFKB
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so486740c88.0
        for <drbd-dev@lists.linux.dev>; Mon, 21 Dec 2026 21:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915797; x=1798520597; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NTjcc1E61tXsbqnojQWd/+xyFP091ionGuVUijv0Mgw=;
        b=g4sUuFKBHJzYse9ZQlgCGJK0HmiuoinuEJB11VkacAHRZnLUtpnZwcv/gPIforj6bT
         46V6hia3brAPFUUK5s1Z6fxa6wduGYTRXisttXNuqBMLw0JkqsMkV94zKDaChXbAeHPN
         Iw3+6AwPonDCIEsID2g/CIc4bGLnNGH3CFDXj423MeiEXhN39w8dhio0lhGNZrORJYRh
         l76X8EvHoSAxncQ2cLVLHM1TDkRxr/sIC4WAAV+9HlFtdcSMwyApOOfd1KDAHJ/AV8v4
         nye/bZog/BPMywze2TZO5Mc3LTjloOmBougGibJDw6OG3kWw0vrWnL9kykSRwo5l94RJ
         cqNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915797; x=1798520597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NTjcc1E61tXsbqnojQWd/+xyFP091ionGuVUijv0Mgw=;
        b=ZurJ9yaH93xDrvSHsR6mewyw7CBMvEoQvsoTxnGbTC0ofd3x6zi86bY6TSm82M3Uwk
         AKRX2Yr2m2C/5AiIf9i8L74obZA6LgFLtI2+VUH4yev9y4XTJVILRpdQCt/mUvE4OSQM
         AfBe6bjIRHWXyh42XSWmKMqIwc2cqbdycG9fcfFrOH0SLri0f+ye1i9Ss2YWCf2gf8gI
         O0/W62sH0bwkXA8zSQ51hJvu1L8McBk43hahQK12JCmAC5Opbpvtq/CcvZDxA1JcZ2kT
         RA2CKXxHHoy4ouAXpue4jxGdMYmWw973Sgp3cHv1r3nDCgTegi442IQOl5sKO6pCo+kk
         RQ6w==
X-Gm-Message-State: AB4q+uEEdP+wo/foIavZ4PBvASIP1yfMDOFMvmtb+K/TvInqeRSSRg2c
	/cD875cmFOeutsql3s1UwZb2ThBrbmcJvEvSqjOzVmwrom4iaq2/+IdC+dvIIw==
X-Gm-Gg: AZFdTZf0NjPggAP62RVmt3189ACdCBFIhN8dsOIS3g3/nQne3KTKVbGjqvQ/3WXSQKY
	FG5puJ2RBCiA9Yxm83iDYRa8aOJB1W17lQ3lgWhU5XObEm3PS4myjGvtEroFyTJtt1GLxaRwjMs
	N4zTA2OjadAToctgE0gCtSOf+VjF8nxMdBUVpkKRfWSWPBGNTTSgKt4lN2FRoE2uiBgD9RHNjLt
	W3fish1gMnNdqSGSx6dLUERYYsKB3DKRT1+R7VyGDKH1Ehg4gg/CHp7HO46kXsclwEAdXOPToDq
	KxpcwuxIBLCdunhQCJKxnDhjnDqv6cFmGTSKBJ3Q7POw4eah3EhiaLs21XOf4hP/SKuVKwbRkNx
	nxJznDgzFx+7amQ3dgx4JeH9cQtLWTu4Dj3xxkJwc7yCybSWr3H1/YiVwmuxDEE8aW6RgAhRSps
	hdecnzLAcGwKbkrseTrN2l3XHce5hch/0X4BEp4AAPZMWzo97fGoWQ8bzLC7zNRSfkS/IArEFuf
	4cTjzEl1t3BWj6nHv4ibvWfxBfCjGM71a7i7xedsU6ZLKviliUNwABngReRgmPj5RTG+VL4AhMn
	Xzv85AN38t/1i5ClOEjAxrMnrEjeMM5Eao/lXp/V1QA8ooh6P5am8n0zk4O7v+nUS3rgvgaUTiE
	B
X-Received: by 2002:a05:701b:4186:10b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c9b731bd69mr862827c88.25.1797915796913;
        Mon, 21 Dec 2026 21:03:16 -0800 (PST)
Received: from localhost.localdomain ([219.251.253.167])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm28766620c88.9.2026.12.21.21.03.15
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 21:03:16 -0800 (PST)
From: Kitae Yoo <kitaeyoo777@gmail.com>
To: drbd-dev@lists.linux.dev
Subject: [BUG] hard lockup after promoting a SyncTarget: unconfirmed-generation hold taken on a completed protocol A write
Date: Tue, 22 Dec 2026 14:03:03 +0900
Message-ID: <20261222050313.44678-1-kitaeyoo777@gmail.com>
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

Hi,

we hit a hard lockup in drbd_find_overlap() on a node that was promoted
while it was still SyncTarget. The request accounting goes wrong a few
milliseconds after the promotion ("Logic BUG" in drbd_req_done()), and
the lockup follows 12 seconds later. We can reproduce the Logic BUG
line on unmodified drbd-9.3.4 with a single 4 KiB write (recipe below).
By code inspection the same path is present in drbd-9.3.5 and in master
(d55a9db2a).

Setup
  - DRBD 9.3.4 (plus three local patches in resync start/cancel and
    peers-in-sync code, none in request or interval code), kernel
    7.0.0-43-generic (Ubuntu 26.04)
  - 3 nodes: A diskful UpToDate, B new diskful copy (SyncTarget,
    Inconsistent, full 30 GiB resync), C third peer configured on B but
    never connected so far (pdsk DUnknown)
  - protocol A, quorum majority, on-no-quorum suspend-io, auto-promote

Sequence on B (dmesg, trimmed)

  repl( WFBitMapT -> SyncTarget ) ... Began resync as SyncTarget
  peer( Primary -> Secondary )                       (A demotes)
  role( Secondary -> Primary ) [e2fsck auto-promote]
  gen-obligation: NONE -> ARMED(promoted)
  gen-obligation: ARMED(promoted) -> MINTING(promoted)
  gen-obligation: MINTING(promoted) -> UNCONFIRMED(promoted)
  sending new current UUID: 71E1BCE5686036ED
  drbd_req_done: Logic BUG master_bio:0 rq_state: e916000, completion_ref = 1
  gen-obligation: UNCONFIRMED(promoted) -> DISCHARGED(promoted)   (+37 us, same thread)
  rotated data generation confirmed durable in a quorate partition
  role( Primary -> Secondary ) [e2fsck auto-demote]
  role( Secondary -> Primary ) [mount auto-promote]
  ... same four gen-obligation lines ...
  drbd_req_done: Logic BUG master_bio:0 rq_state: e916000, completion_ref = 1
  ...
  (+12 s) watchdog: CPU3: Watchdog detected hard LOCKUP on cpu 3
  Comm: drbd_s_vol-80ed
  RIP: drbd_find_overlap+0x4f/0x90 [drbd]
   drbd_find_conflict+0x5b/0x2b0
   drbd_conflict_send_resync_request+0x5e/0x2e0
   w_resync_timer+0xa74/0x12a0
   drbd_sender+0x168/0x490

rq_state e916000 is RQ_LOCAL_COMPLETED | RQ_LOCAL_OK | RQ_WRITE |
RQ_IN_ACT_LOG | RQ_UNPLUG | RQ_COMPLETION_SUSP | RQ_UNCONF_GEN |
RQ_COMPLETED_OK. So the request had already completed its master bio
and then got the unconfirmed-generation hold.

Promotions of the same node with an UpToDate disk go MINTING ->
DISCHARGED directly and show none of this.

What we think happens (line numbers from master d55a9db2a)

0. C has never been connected to B, so on B its current_uuid is 0 and
   a_lost_peer_is_on_same_cur_uuid() is true: the promotion mints a new
   current UUID. With C connected first we do not get UNCONFIRMED.

1. B is diskful but Inconsistent, so drbd_uuid_new_current() does not
   take the get_ldev_if_state(device, D_UP_TO_DATE) branch
   (drbd_main.c:5830) and ends up in GEN_OBL_UNCONFIRMED. The comment
   above hold_completion_for_unconfirmed_gen() says only a diskless
   primary gets there.

2. Protocol A: the request has no RQ_EXP_*_ACK. HANDED_OVER_TO_NETWORK
   clears RQ_NET_PENDING, the local write completes, completion_ref
   reaches zero and the master bio is ended.

3. The peer is in a resync state, so the data packet carries
   DP_SEND_WRITE_ACK anyway (DP_MAY_SET_IN_SYNC, drbd_main.c:2616-2622)
   and A answers with a write ack for that already completed request.

4. The ack reaches ack_common (drbd_req.c:1499).
   hold_completion_for_unconfirmed_gen() is true, so
   mod_rq_state(req, m, peer_device, RQ_NET_PENDING,
                RQ_NET_OK | RQ_COMPLETION_SUSP | RQ_UNCONF_GEN)
   runs. RQ_NET_PENDING is already clear, so no reference is dropped,
   but setting RQ_COMPLETION_SUSP takes one: completion_ref 0 -> 1 on a
   completed request.

5. The barrier ack drops the last done_ref. drbd_req_done() sees
   completion_ref == 1, prints the Logic BUG line and returns before
   drbd_remove_request_interval(). The request leaves the transfer log
   in the same walk and is freed with its interval still linked in
   device->requests.

6. (Not proven, we have not opened the vmcore yet.) The resync conflict
   search later walks into that interval. The node the CPU was stuck on
   has sector 2, size 1 KiB, which fits the ext4 superblock write of
   e2fsck/mount, and the search keeps going right from it.

Reproduction (3 lab nodes, kernel 7.0.0-43, 20 ms netem delay on A->B
optional; it also triggers without the delay)

  1. Resource with A diskful UpToDate (some GiB of data), C diskless,
     options as above, c-max-rate low enough to keep the resync running.
  2. On B, drop all TCP to and from C (iptables), then add B as a
     diskful copy. B becomes SyncTarget, C stays Connecting/DUnknown.
  3. Demote A (umount).
  4. On B: open the device O_DIRECT|O_DSYNC, pwrite 4 KiB, close.

  Result: the Logic BUG line with rq_state e916000, completion_ref = 1
  on the first write, 3 of 3 runs (2 on our build, 1 on unmodified
  9.3.4). We rebooted B right after the line each time, so these runs
  do not show the lockup itself.

Fix for the crash path we are running now

Take the hold only for an ack the request was waiting for. RQ_EXP_* is
set once at NEW_NET_WRITE and never cleared, so this needs no extra
locking, and a protocol A request then never takes the hold:

--- a/drbd/drbd_req.c
+++ b/drbd/drbd_req.c
@@ ack_common:
-		if (hold_completion_for_unconfirmed_gen(req)) {
+		if ((req->net_rq_state[idx] & (RQ_EXP_WRITE_ACK | RQ_EXP_RECEIVE_ACK)) &&
+		    hold_completion_for_unconfirmed_gen(req)) {

Tested on 9.3.4 with this change (same 3 nodes): 33 writes through the
recipe above with no Logic BUG line (an instrumented build counted 27
late write acks on completed protocol A requests, none took the hold);
e2fsck, mount and file writes on B across the end of the resync, then
online verify with 0 out-of-sync and matching file checksums on A;
protocol C still takes and releases the hold (5 of 5, write returns in
1.5 ms); 20 s and 40 s connection cuts with a running writer, including
loss of quorum and resume, read back clean on both copies. Ten protocol
B writes in the same setup took the hold on P_RECV_ACK and released it,
without a late write ack hitting a completed request.

By code inspection this alone does not cover protocol B during resync
(P_RECV_ACK first, then the resync-forced write ack; also a write
issued between setting exposed_gen_epoch and the transition to
UNCONFIRMED). For that the hold
reference would have to be taken with atomic_inc_not_zero() on
completion_ref, and skipped when it fails.

Questions

- Is UNCONFIRMED intended for a diskful node whose disk is not
  UpToDate, or should that case be handled differently?
- With protocol A the hold only ever applied by accident (resync-forced
  acks). Is confirm-before-complete meant to cover protocol A at all?
- hold_completion_for_unconfirmed_gen() and publishing the hold are not
  serialized against the confirming transfer-log walk, and
  NEW_UUID_CONFIRMED / COMPLETION_RESUMED clear the hold for the whole
  resource. Can a hold taken right after the walk be left without a
  release?
- Should drbd_req_done() be able to leave a linked interval behind when
  its sanity check fires?

We can provide the full dmesg and the vmcore, send the change as a
patch against master, and test other patches on the 3-node setup.

Thanks,
Kitae Yoo
