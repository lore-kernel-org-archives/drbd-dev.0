Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352164;
	b=rz1YhbrsWJgJNwerjwP6LXeq+hDqK2HTy12DWaLzWlQjrn33lcAezlSjnt0KRlIReuoz
	 mvuhXGUqAOWE2qcU9CkfLLJ+Kd0izTZxB9Kx1uVAgvX7x6yBV8tAj326rJcREvSr6IHyo
	 5Swef9WMDI7+/i84Iq6eofdOVnUu3ZcfG55CyFWLBWmxKQpxZuHJSbMD3kP6cDFE7z+4Q
	 oCa6BT8NybngPSTj4bAp9uQDIkVwUr0oodnIoJLxgA3pTS0j+aJLUzRNcwSils4H6FQUK
	 xwf+fVySha0haSCaU2LonItOWELBm53tlLJVii2hBIYpmjJKcO7AHjJXcnm/DqhMyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hLKLyJLZeNw0tcbWwgtkqibjZCPUqze5NO9TElBX6Y0=;
	b=C53Nfv0ypfzkdWZbkVzoN4+TQNbWGxHr9cIqoiWvsoKrQsUQFwzhtrXaG++p2EYkmFM3
	 YbuFTU/tuAyvaeDGkmldvvzcuoCC/mMgkIUM03yw74vT8ElgBwYV3Z139g31V5Doozqa4
	 yAWXKvN4qNTzYd/18FAjFfVJ++nA/Qi1KSPHkdHKnSRV6IkaaUOGmql6oqHQhHlEWBYY1
	 68Ru6VU917jjKLBNMXjsIx1KE33NQ+RhQpu5eAPPDLsMnsSsz/HSyaZRDg2LP8MsVHFwG
	 qPfjgOSmqG50cTAKnbWqiHrk1NfunOrKc+R6V3EyQDzwKA6DbB2s/NavIAu/mc48M9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lukits.com;
	spf=pass smtp.mailfrom=lukits.com;
	dkim=pass header.d=lukits.com header.i=@lukits.com header.a=rsa-sha256 header.s=google header.b=Ij1Xn1ZD;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A51606A31A
	for <drbd-dev@lists.linux.dev>; Sun, 27 Dec 2026 06:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lukits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lukits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lukits.com header.i=@lukits.com header.a=rsa-sha256 header.s=google header.b=Ij1Xn1ZD
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso1361281a91.1
        for <drbd-dev@lists.linux.dev>; Sat, 26 Dec 2026 22:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukits.com; s=google; t=1798352163; x=1798956963; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLKLyJLZeNw0tcbWwgtkqibjZCPUqze5NO9TElBX6Y0=;
        b=Ij1Xn1ZDg19ppCp3Zyr/FJxWNeXjuPAULi+8TgorXZhEY7rVU/gEntWX0bU5DWnaH7
         e+DtyXwZmFAiEZN9mgn4UvYnXWI0KhhH//wHpSI47kgH9MakEVYa3e+Wv5zmXUOeofhm
         HVtPwm9XSqifHScs6idWUcO8h4xre8yCMPOHs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352163; x=1798956963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLKLyJLZeNw0tcbWwgtkqibjZCPUqze5NO9TElBX6Y0=;
        b=dtOXHVD4r2yiAgcc32CkPF7iTQ8R/hETOVwHqmxup3nWIPpvtVfh7bVplG3QyT5xqm
         /PhIR1q0TtDeW5iKsrTn7l4F+pvNeNQGLH8qMV7z+NQyXQQHKyUb4st4pObjCiIDjMRA
         EKRaSRBIoUBRKX0xWTkWn9iMflFzBM+lV8ck4gLS9R6toJdpIkyMHu0gGood9GdcezAy
         WS8WSORTm0CJ5zguZKmvV+xzjyF/OvsAKsET/qisze1eUsTnl53RPkI9N6rJI7wnQXRw
         D+dNJbC2x5PJhRx00OC12+MKFkvZMoMm7uY8IIpVaD0adn5+4Fs8eKd/NCA6TAxvRMuL
         qvpw==
X-Gm-Message-State: AB4q+uGbCdCS/LMSqJF6EUHM1oHzrY0+kag1BSg6BeU7fZ0V7Wjmv6fy
	hqU9+pubdsvP70BgXi1xRm1kyJw89IxtJMbH4JZMiPBl9wD2BSSed8N7TJT7xu9uC/Cn0kMn27g
	66nPaC/x0fL6jOioVW+rcF4UL7yY+Q98hqBt/oTDM7YYKPXYl/CfILeXGmozP+DpHtus/2ZWt1G
	T5Vr2OtxWwo8aiRXs+seLWwK3QsFF3L1oWuJJrvC07OzenDvZy
X-Gm-Gg: AZFdTZdTB0aofYbu1p34w9V1znvkRUYyT1RzNYXSGwaFtmZbU+9Wp0+EZvgjx2xRGFg
	Udq4SuRbhMomzNg5LNzRPsmJJkjjvJbnI9695kR1/VpyAqU+m5wBV+rQiXYSX8GjG6qRlavNnsC
	8p+8XU0y5D/zuQlqTwHoGA65eim/hj7lh9InUf57I+Ho50+tdJpgEPTcwtKySml/BgBfdQWt5Il
	lNwRZGKhE/y61t+BGGm11M4Oi2UYenMgoB3KwPxEVIIO5wucyvX3Z79blv8dNAUEwK4Oc5xXDrA
	JTDm0GhAXqDN2ggZWknq2/HM+lNOv2pSkv/GpvjzACQ/16MCMmpchYBhSWd6wEYcpTQuG/TWT7I
	H4Oo0y/9ScbC/2bOIb8Q9EeGXgLzn0bUdbCq4p/SCGhxnfDpi1TPaJ5plFMCVGKvJ6lWc3LXIrc
	fyR1VmKTEVZYQKCSSff9recHujd+s5TeFzcnL2SW0eD/yDJFI6txDTtgZgMRVsLknR2xegL7mBU
	KCYkRX4JnV01sDdvwCy/XUNJdRj9+NwRlIxZlGb8bfuRJhRvp+l6KTBjWwDf3sBF9RIfxzN3Z2J
	OPK0YNpY9V/uIVFK3tqm1BkUtkybHdQeWZSdPrhXsKw0xGawcuBXxA==
X-Received: by 2002:a17:90b:33c8:b0:3bb:bc0e:24a1 with SMTP id 98e67ed59e1d1-3bbbc0e27f6mr12017713a91.23.1798352162625;
        Sat, 26 Dec 2026 22:16:02 -0800 (PST)
Received: from localhost ([2403:6200:8851:e78f:50e:7f1c:6a27:efc6])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm8469624a12.25.2026.12.26.22.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:16:02 -0800 (PST)
From: Theera Suwanchatree <theera@lukits.com>
To: drbd-dev@lists.linux.dev
Cc: poper@lukits.com,
	Theera Suwanchatree <theera@lukits.com>
Subject: [PATCH] drbd: fail a write that waited across a forced demotion
Date: Sun, 27 Dec 2026 13:15:21 +0700
Message-ID: <20261227061521.1487-1-theera@lukits.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

In failover tests with on-no-quorum suspend-io and
on-suspended-primary-outdated force-secondary, an old write from the
former Primary replaced data that the new Primary had already
acknowledged. Both disks ended up with the old block. Both were
UpToDate, and the log says nothing about the overwritten block.

What happens:

1. node-a is Primary and loses both peers while a write is still waiting
   inside DRBD. IO is suspended.
2. node-b is promoted and writes the same block.
3. node-a is demoted by force and reconnects, which ends the suspension.
4. The old write is submitted on node-a. It goes to the local disk and
   to node-b.

drbd_submit_bio() checks the role and cached_err_io, but only before the
write can wait. If the write was parked on suspended_reqs, do_retry()
passes it to __drbd_make_request(), which is past those checks. This
happens every time, it is not a race. a635a39fae7c ("drbd: complete
resumed writes against the new io-error state") mentions this case as
not covered.

A write sleeping in inc_ap_bio() can get through as well. The forced
demotion wakes it up, and if it only runs after IO has been resumed, it
is submitted. This one is a race.

The drbdsetup man page says a forced demotion "causes all pending and
new IO requests to terminate with IO errors". So check the role and
cached_err_io again in drbd_send_and_submit() and fail the request
there. Postponing it is not enough, a Secondary without cached_err_io
would retry it forever.

The cached_err_io check also covers reads, and a Primary with an
io-error policy. drbd_req_complete() already failed those requests, now
they are not executed first.

This needs f9e7eb95a352 ("drbd: release conflicts when removing a write
from the interval tree"). Without it the retried write and a resync of
the same block can wait for each other forever, and this patch makes
that more likely.

Fixes: 6e155c85c3e2 ("drbd: introduce fail_io state member to abort all pending and future IO")
Fixes: e9d4b48d1518 ("drbd: let I/O drain when userspace freezes I/O on a DRBD device")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Theera Suwanchatree <theera@lukits.com>
---
I used Claude for this. It found the bug, wrote the patch, ran the tests
and drafted this mail.

Tested on kernel 6.8 with three nodes, two with a disk and one diskless,
always the same build on all three. Rounds in which newer data was lost,
counting only those where a write was still waiting when IO was resumed:

  9.3.5                  26 of 26
  ed422b29               28 of 28
  ed422b29 + this patch   0 of 26

If nobody takes over and node-a is still Primary when it reconnects, the
parked writes succeed as before (2 rounds).

The patch also applies to 150ebd3e01d6, but I have no build or test
results for that one. The comment that 86b3760278c9 adds in
may_inc_ap_bio(), "a request to be failed is executed first", is no
longer true with this patch.

Not covered: drbdsetup secondary --force on a Primary that is connected
and not suspended. From reading the code, writes that are already in the
transfer log are still sent after the role change. I have not tested
that.

Script to reproduce it with one block. The last read on node-b gives OLD
without the patch and NEW with it.

#!/bin/sh
# Overwrites two blocks, so use an empty test resource.
#
# R needs a disk on node-a and node-b (both UpToDate), a diskless third node
# and internal meta data. Options: protocol C, quorum majority, on-no-quorum
# suspend-io, on-no-data-accessible suspend-io, on-suspended-primary-outdated
# force-secondary, rr-conflict retry-connect, auto-promote yes.
#
# LV is the backing device on node-a (device-mapper), PORT the TCP port of R.
# Add 1024 to BLOCK for every further run, its 4 MiB area must not be in the
# activity log yet.
#   R=r0 DEV=/dev/drbd0 LV=/dev/vg0/r0 PORT=7789 sh late-write.sh
A=${A:-ssh root@node-a} B=${B:-ssh root@node-b}
: "${R:?}" "${DEV:?}" "${LV:?}" "${PORT:?}" "${BLOCK:=2048}"
# clean up node-a, also after Ctrl-C
trap '$A "dmsetup resume $LV; nft delete table inet latewrite" 2>/dev/null' EXIT
trap 'exit 1' INT TERM
write="dd of=$DEV bs=4096 count=1 iflag=fullblock oflag=direct conv=notrunc"
peek="bs=4096 count=1 iflag=direct skip=$BLOCK 2>/dev/null | head -c 3"
# hold the device open to stay Primary
hold="(exec 3<>$DEV; sleep 60) >/dev/null 2>&1 </dev/null &"

$A "$hold sleep 1; printf %-4096s first | $write seek=0 2>/dev/null"
echo "node-a is Primary. Its disk gets stuck, then one write (OLD) is issued"
$A "dmsetup suspend --noflush --nolockfs $LV
    (printf %-4096s OLD | $write seek=$BLOCK) >/tmp/late-write.log 2>&1 </dev/null & sleep 1"
echo "node-a loses the network. Once IO is suspended, its disk answers again"
$A "nft 'table inet latewrite {
      chain i { type filter hook input priority -300; tcp sport $PORT drop; tcp dport $PORT drop; }
      chain o { type filter hook output priority -300; tcp sport $PORT drop; tcp dport $PORT drop; }
    }'
    until drbdsetup status $R | grep -q suspended:quorum; do sleep .2; done
    dmsetup resume $LV; sleep 1"
echo "node-b takes over and writes the same block (NEW)"
$B "until (: <>$DEV) 2>/dev/null; do sleep .5; done; $hold sleep 1"
[ "$($B "dd if=$DEV $peek")" = OLD ] &&
    { echo "RESULT: none. node-b has OLD already, node-a's write did not wait"; exit 4; }
$B "until printf %-4096s NEW | $write seek=$BLOCK 2>/dev/null; do sleep .5; done"
echo "node-b reads: $($B "dd if=$DEV $peek")"
echo "node-a gets the network back"
$A "nft delete table inet latewrite; sleep 2
    until drbdsetup status $R --json | tr -d ' \n' | grep -q '\"disk-state\":\"UpToDate\".*Connected.*Established.*Connected.*Established'; do sleep .5; done"
echo "node-a's writer got: $($A "grep -o 'Input/output error' /tmp/late-write.log || cat /tmp/late-write.log")"
$A "drbdsetup status $R"
echo "node-a's disk holds: $($A "dd if=$LV $peek")"
got=$($B "dd if=$DEV $peek")
echo "node-b reads: $got"
case $got in
NEW) echo "RESULT: ok" ;;
OLD) echo "RESULT: node-b's acknowledged write is lost"; exit 3 ;;
*) echo "RESULT: none. The last read on node-b failed"; exit 4 ;;
esac

 drbd/drbd_req.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drbd/drbd_req.c b/drbd/drbd_req.c
index 6142ffd0..3ee75fd0 100644
--- a/drbd/drbd_req.c
+++ b/drbd/drbd_req.c
@@ -2268,6 +2268,26 @@ static void drbd_send_and_submit(struct drbd_request *req)
 		maybe_pull_ahead(device);
 	}
 
+	/* drbd_submit_bio() tested the role and cached_err_io before the request
+	 * waited (inc_ap_bio(), activity log, conflicting request,
+	 * suspended_reqs).  A forced demotion may have come in between, and the new
+	 * Primary may have written the same block already.  Fail the request here;
+	 * it must reach neither the local disk nor a peer.
+	 */
+	if (device->cached_err_io ||
+	    (rw == WRITE && resource->role[NOW] != R_PRIMARY)) {
+		if (req->private_bio) {
+			bio_put(req->private_bio);
+			req->private_bio = NULL;
+			put_ldev(device);
+		}
+		/* No backing bio will complete: a resync or peer write of the same
+		 * block must not wait for one.
+		 */
+		set_bit(INTERVAL_BACKING_COMPLETED, &req->i.flags);
+		goto out;
+	}
+
 	/* A write admitted before a divergence-start event must not enter the old
 	 * generation; its retry waits in inc_ap_bio_cond(), which mints first.
 	 */

base-commit: ed422b29d66951c2e3fb3b98947791f5a43a684d
-- 
2.43.0

