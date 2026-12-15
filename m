Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=134.60.1.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355119;
	b=f+3ZFvLKuqeBBn0r5VF3DH8JvswQ89jO2gbvOsQIVVQSlNp19iYmwyf4yxfpiiFaDEGP
	 /lpoJf7EGGjA3vFYbG7goYIuwesBn1CIMDMZKEHYV++JgwHczRxbY4Hru+JMaimDFtZ8P
	 94THQbCuGmF/VUV4ExMT2/t3UaiL8+u5/K1cz6HyfmGUikCmbCWauYOuFXlB0zOXsMxKI
	 +Wz5kKJW5A2SkAgFVYCpZJqXz55VebdPIWwp5IuXWwwJX15MSxUaqvsnMi1EpI2NzuRIX
	 aXdXskIL2vYkVClAeb0WTV4YO0YX4PcCKYEZZ/ZoHMS65cPzSHe7gVpi5t1GDf2r6BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bPt8c7FOIFqlv8uV+N20VhF4Q0urulUzMELrY8ucH9A=;
	b=RdPFPABlfDFizA3iYaqXFklJqoNRvqKn5dvGvPWutlgEQtI2FkoEJnG7lv445MK4AYV7
	 6Nb2Q5BAnGW/MyKeZpLfW6b7bzfbknyXDiW+QDdS8RTQG3xCJ5VcziQW0MkbN9FPv/s0g
	 MdpPExcd33ZOdPDF55nTDygFanSnJqpDrNvzS/8Hyj5+AO74rtyY7aTiwnWUXIWHap/qQ
	 oQ20g34w/2qbjYtq0Pba7eIlgBUH1ZLOo0m0c+dLe1yTchkWQ8qHIn5JjZcKaMiO7YxLE
	 OMS4+SmU41NT1lUU8IYJ/VZKuc8RwUkD2tNO2hvivI+Fpb1xrri3ElVbRDEUPxW8lMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uni-ulm.de;
	spf=pass smtp.mailfrom=uni-ulm.de;
	dkim=pass header.d=uni-ulm.de header.i=@uni-ulm.de header.a=rsa-sha256 header.s=mailout header.b="Mw1ee//y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=134.60.1.11
Received: from mail.uni-ulm.de (mail.uni-ulm.de [134.60.1.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12501606A31F
	for <drbd-dev@lists.linux.dev>; Tue, 15 Dec 2026 17:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12501606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uni-ulm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uni-ulm.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uni-ulm.de header.i=@uni-ulm.de header.a=rsa-sha256 header.s=mailout header.b=Mw1ee//y
ARC-Seal: i=1; d=uni-ulm.de; s=mailout; a=rsa-sha256; cv=none; t=1797355115;
	b=pOl5HdQo4eQTHIkB6plu2/JWkLe2OV2TnB/fzW3gWcmBzsiceqR0Qd4eNEB8UhajEBA4
	 xXbyaMxPkltfpjPlpZgkboHgILkyOPvxDfBG5F0hENAC2oWsB+DuLNipVoYvyBRhXVSo6
	 rNyfgg0AYOAHNs7g+WIX9VQHTSYuDRzmm8=
ARC-Message-Signature: i=1; d=uni-ulm.de; s=mailout; a=rsa-sha256;
	c=relaxed/simple; t=1797355115;
	h=From:To:Cc:Subject:Date:Message-ID;
	bh=sILkel/DQA+2Sro5ak3dzBO7kro4ghUm60pc6XpyPe0=;
	b=YPnXLiI9STNS1EO96pfCyYA3qEwBWskyDOhSjEdQr/Q+KQyQ11Dtb4J/A3oHUJMhpvG2
	 +ZM8jKqCz+0ybu4FsrDln3fa6aZAgoWmDYtAMR6/AY/5Gw+Goo1iX5Fy9bXYVx5eE8hjW
	 pkAW/Un5zT3o0Yn6QfcUQW78W+Ta2YJJV0=
ARC-Authentication-Results: i=1; uni-ulm.de; arc=none smtp.remote-ip=127.0.0.1
Received: from mail.uni-ulm.de (localhost [127.0.0.1])
	by localhost.rz.uni-ulm.de (8.18.1/8.18.1) with ESMTPS id 6BFHIZA6025763
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:18:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=uni-ulm.de; s=mailout;
	t=1797355115; bh=sILkel/DQA+2Sro5ak3dzBO7kro4ghUm60pc6XpyPe0=;
	h=From:To:Cc:Subject:Date:Message-ID;
	b=Mw1ee//yM30xwcDUOil29fq3kUol2WoNoCsTFTo6slykHQD1utAW9ZJ84WgvqCPcV
	 TVMPfoc7K7ffbRJnQ0hIwdHVnx5Nl7bcbaqyyGbFCk+5g76cZAGGLALbTghHqihSns
	 xD8C7cubZzbh9TMh23dc0MWUr6LrBMUA1JuR2qwc=
X-Virus-Scanned: amavisd-new at uni-ulm.de
Authentication-Results: uni-ulm.de; arc=none smtp.remote-ip="2001:7c0:3101:4018:281c:e66f:10f8:7b94"
Received: from ki-dhcp-49.informatik.uni-ulm.de ([IPv6:2001:7c0:3101:4018:281c:e66f:10f8:7b94])
	(authenticated bits=0)
	by mail.uni-ulm.de (8.18.1/8.18.1) with ESMTPSA id 6BFHIYEn025755
	(version=TLSv1.3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:18:34 +0100 (CET)
From: Yevgeny Kazakov <yevgeny.kazakov@uni-ulm.de>
To: drbd-dev@lists.linux.dev
Cc: philipp.reisner@linbit.com, lars.ellenberg@linbit.com,
        christoph.boehmwalder@linbit.com,
        Yevgeny Kazakov <yevgeny.kazakov@uni-ulm.de>
Subject: [PATCH] drbd: count only rs_in_flight for the last reply of a stopped resync
Date: Tue, 15 Dec 2026 18:18:32 +0100
Message-ID: <20261215171832.82908-1-yevgeny.kazakov@uni-ulm.de>
X-Mailer: git-send-email 2.56.1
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

Since commit d2a7fd360d33 ("drbd: drain a weak sync source before
resyncing"), the reply that completes the outstanding resync work of a
peer device that no longer makes requests queues resync_work, and
w_resync_timer() then clears resync_active. Nothing else reliably does:
the resync timer is only re-armed by make_resync_request(), which runs
only while the peer device is SyncTarget, and rs_depth_resume() only
queues resync_work for a checksum resync that was deferred at the depth
bound.

Commit fba426dde661 ("drbd: count resync work parked at the depth bound
as outstanding") changed the test in rs_sectors_came_in() from
rs_in_flight to drbd_rs_outstanding(), which adds rs_sect_parked. That is
right for a SyncTarget that paces new requests, but it also applies to
the peer device whose resync check_resync_source() just aborted. A reply
that arrives after the abort, and after the
drbd_cancel_conflicting_resync_requests() call there, is written via
drbd_conflict_submit_resync_request() and may be parked at the depth
bound before rs_sectors_came_in() runs for it. When the last reply
arrives while any write of that peer device is parked,

	rs_sect_in >= rs_in_flight + rs_sect_parked

is false and no work is queued. When the parked writes are submitted
later, rs_sect_parked drops and nobody evaluates the test again. If the
resync timer armed by the last SyncTarget round already ran before that
reply (it then kept resync_active, since replies were outstanding),
resync_active stays set on a peer device that is Established, and
drbd_select_sync_target() keeps the resync from the Primary in
PausedSyncT without a resync-susp reason, until the next connection
loss.

Seen in a 3 node test (DRBD master, 4 resources, 20 ms link delay,
c-max-rate 100M, c-fill-target 1M) after "My sync source became a weak
node, aborting resync!": the drain in check_resync_source() completes
with rs_sect_in == rs_in_flight, rs_pending_cnt == 0, backing_ee_cnt == 0
and rs_sect_parked == 0, and resync_active is still set minutes later.

w_resync_timer() only compares rs_sect_in with rs_in_flight, so for a
peer device that is neither SyncTarget nor VerifyS use the same test in
rs_sectors_came_in(). SyncTarget and VerifyS keep counting parked work,
and keep polling with the resync timer anyway.

Fixes: fba426dde661 ("drbd: count resync work parked at the depth bound as outstanding")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yevgeny Kazakov <yevgeny.kazakov@uni-ulm.de>
---
Hello,

first a disclosure, so that nobody has to guess: I am not a DRBD or
kernel developer and I do not know this code base. I run DRBD with
LINSTOR under IncusOS, and I hit resyncs that stayed in PausedSyncT. The
analysis, the test setup and the patch below were produced by Claude
(Anthropic AI agents), working in test VMs that I provided. I read the
results and I can reproduce the test runs, but I cannot vouch for the
fix as a maintainer could. Please review it critically; I am happy to
re-run any test you suggest, and if the approach is wrong I would
rather learn what the right one is.

Symptom

Three diskful nodes P (Primary), S and X, protocol C, one resource of
several in parallel. X returns and resyncs from S (SyncTarget) while its
link to P is PausedSyncT ("connection dependency"). The P<->S link is
cut for a few seconds, S becomes a weak sync source and X logs:

  My sync source became a weak node, aborting resync!
  repl( SyncTarget -> Established ) [abort-resync]
  ...
  select_sync_target: want node <P> but resync_active on this peer ...

The resync from P to X then stays PausedSyncT. resync-susp shows no
reason, nothing is pending or in flight, and it does not move until the
connection of the aborted link is torn down.

Cause (from reading the code; please check)

See the commit message. resync_active of a link that is no longer
SyncTarget is cleared only by w_resync_timer(). The only event that can
queue that work after the last resync timer run is the last reply, via
rs_sectors_came_in() -> drbd_rs_all_in_flight_came_back(). Since
fba426dde661 the comparison there includes rs_sect_parked, and the
un-park sites do not re-run it.

Tests

The setup is Debian 13 VMs (kernel 6.12.121+deb13-amd64), 3 per cluster,
4 resources of 900 MiB each, 20 ms netem delay, a writer inside the
resyncing range, and an nft drop of the P<->S link for 4-10 s at 20-80 %
of X's resync. The natural rate is low (about 2 % of iterations), so for
the main comparison I used a debug patch that pins the two timing
conditions (fire the pending resync timer right after the cancel step in
check_resync_source(), and hold post-cancel resync writes of a
non-SyncTarget link at the depth bound for 2 s). That patch is
instrumentation only and is not part of this submission.

- master 4eb852686, forced, 20 iterations per arm:
  without the patch 12 wedged links, with it 0 (Fisher exact p = 4.5e-5).
- master 4eb852686, natural, 100 iterations per arm:
  2 wedges without the patch (both with the same instrumented path),
  0 with it. Not significant (p = 0.5).
- 9.3.5 (GIT-hash b85d6fd4), forced, 20 iterations per arm, two seeds:
  without the patch 8 of 40 wedged, with it 0 of 40 (p = 0.0053); per
  abort with replies still outstanding 8 of 11 against 0 of 11.
- 9.3.5, natural, about 90 iterations per arm: 1 wedge without the patch
  (same mechanism), 0 with it. No power for a 2 % event.
- No oops, WARN or error in the 132 patched natural/forced 9.3.5 rows.

The patch applies to master, to 9.3.5 and to drbd-9.2.21 (git apply
--check). Not done: checkpatch.pl and a sparse run (I did not have the
kernel tree set up for it), tests with a real disk (all test volumes are
partitions of one virtual disk), and any test with LINSTOR on top.
Workaround until a fix is in: "drbdadm disconnect" and "connect" on the
aborted link; the resync then resumed within about 30 s in my tests.

Scripts and raw logs of the test runs:
https://github.com/ykazakov/drbd-resync-stall-x20/tree/85bc27b

One more thing I saw while testing 9.3.5, in case it is useful for a
9.3 backport: after the same weak-source abort, a SyncTarget got stuck
because the sync source never received an ack for a resync write that
the target had cancelled (the source kept three 1 MiB ResyncRead
intervals, pending 3, and its own resync writes queued behind them).
That is what bcf7167914e3 ("drbd: answer a cancelled resync write with
P_RS_NEG_ACK") fixes on master; I found it only by code reading and the
saved debugfs state, and did not run 9.3.5 with that commit.

Thanks,
Yevgeny Kazakov

 drbd/drbd_receiver.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drbd/drbd_receiver.c b/drbd/drbd_receiver.c
index e319e13f..ec9d2484 100644
--- a/drbd/drbd_receiver.c
+++ b/drbd/drbd_receiver.c
@@ -324,10 +324,28 @@ static struct drbd_epoch *previous_epoch(struct drbd_connection *connection, str
 static void rs_sectors_came_in(struct drbd_peer_device *peer_device, int size)
 {
 	int rs_sect_in = atomic_add_return(size >> 9, &peer_device->rs_sect_in);
+	enum drbd_repl_state repl_state = READ_ONCE(peer_device->repl_state[NOW]);
+	int outstanding;
 
 	/* When resync runs faster than anticipated, consider running the
-	 * resync_work early. */
-	if (rs_sect_in >= drbd_rs_outstanding(peer_device))
+	 * resync_work early.
+	 *
+	 * Only a peer device that makes requests paces them against the work
+	 * parked at the depth bound. Once it has stopped (weak sync source
+	 * aborted, resync paused), the last reply is the only event that
+	 * queues the resync_work which clears resync_active, and
+	 * w_resync_timer() checks rs_sect_in against rs_in_flight alone.
+	 * Taking the parked writes into account here would skip that last
+	 * reply whenever a write is still parked when it arrives; unparking
+	 * does not come back here, so resync_active would stay set and
+	 * drbd_select_sync_target() would keep every other sync target paused.
+	 */
+	if (repl_state == L_SYNC_TARGET || repl_state == L_VERIFY_S)
+		outstanding = drbd_rs_outstanding(peer_device);
+	else
+		outstanding = READ_ONCE(peer_device->rs_in_flight);
+
+	if (rs_sect_in >= outstanding)
 		drbd_rs_all_in_flight_came_back(peer_device, rs_sect_in);
 }
 
-- 
2.56.1

