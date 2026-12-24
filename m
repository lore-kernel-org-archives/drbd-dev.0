Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076605;
	b=ZP8i1EgMpCEW0qzuysBNo9YjKHf1UagND8HlZOtSODQXjnYY+l8H3/zLditNrhnuPwFP
	 BlLBPk9LGYl96CwzilN4/twS6KEj/7z5A1hHHSqAh++CD1emc6UHZQVF0KEzDPxS3Zvdv
	 VQgp++IXeb4q10ZYY1IzSiI4QbyTXMaL0qrI6kEvXeS+dHZSZ3ReULJLsq5YJZgap9zcd
	 ZDSgiOd00MxPyK9cSIzKCKM+AQwtz4lV7LWhZYLRDhHyaWe3nopvsqNvIgCNCwAgDhRjs
	 Y5PufStrD2EF6IYeDe1VGHZy4l39E8y9CI5aCEKcShlQRvWVlSshAYRlTEO6Q+YKP7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L6F6B7mPlQyikdLWCby7mUpeHXtP9jdSWnxeo+puzHM=;
	b=OgrY/+rYkN6395EQTVYqAaBiBmC3WqnT8EFyfsA1iVS7iUoH61+Pl6PzbdcoC+6hHKMy
	 9qyo7zeQ+m53sKNXdryI1tVaCyZirbjtlyvVBKN7nPMrWlHhdGutZDC7eckZp8fwPVhsV
	 13D6Jky4s2vlXeFYmBzoMESydxGtc7ccqduN46oySVa9GKxvKba9b6uuOvH/HYflEVGM0
	 68BaiX6fkaZbTVvhySIcoLwtVI8ZPCxKpE+15OsgfgVqrdqKM+jOhaBQiZVURgzc/VFoD
	 WxNKw919Y33GNlcu3/aSCMYKLtL/FQRRph9MkIM9WZajhuy/BQICaxutJkK8w8j9T7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNptz3E7;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1029D606A31A
	for <drbd-dev@lists.linux.dev>; Thu, 24 Dec 2026 01:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1029D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNptz3E7
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so3778435eec.0
        for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 17:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076604; x=1798681404; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L6F6B7mPlQyikdLWCby7mUpeHXtP9jdSWnxeo+puzHM=;
        b=aNptz3E7qoCR1l8dZYhIuwbfvlDiBQQPEuVG34BwMVqyC7B8oH/L0k49yRIdSwjH4c
         +yp8qZ89jEGiYfZ328WVQxi53RMMtwcgO4s59/dYzQjaWUNIMAJE35KD2bKI6aUPQZ7h
         e3f3q09M8mG9mtZyAj/ZuTPQIk5Y3INh4VZHgsRFLhPHGrhFC/8Jmzh8ALB9uQKFPfg9
         0AAoWJnJ/eedJnoOrLTjN2VitZt4ulqUZmvR49RW394RxbQ1tXs833gLV3FlNShQkG3s
         HNmbCcnBbw9Qq7IHeo0/s/X9hg4x5JEtECH9IkPRJ6sKH9qfrWp3p7MLGPqZAePj9CDW
         tvZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076604; x=1798681404;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L6F6B7mPlQyikdLWCby7mUpeHXtP9jdSWnxeo+puzHM=;
        b=EBgVGE8EobXbfCBivd6+mvV2w7jn6C8V+sQvOxVLdaApvrg54SC0JwXtjqLn1Ib6xK
         l5v6Dp789oAus4bSq7dytrKWLt4+3vQjirLQfh8ZbCAUe0r6IfmvxwsFwL2mn7yqPmlg
         LJu/JtzBK/fTX4VUdE3pXId5KSnpazTGHU437lA/zdl1CGZePmFPc5zviaAuKby5d2iY
         kAL/iulExnr7+BDB5MxBpoTb0eq7jxRpQ6h9V3SJswhOUK7ATkT+qRI6S6DX0F2/N45M
         FeC+/Tnp00JmwvQ4ZXZsadivuacU2SfyGh1R3Da+963f6ZaNRt0R78rTkxZLNqGt1/1T
         GTlA==
X-Gm-Message-State: AB4q+uGw7FzFvUVeTfxHQPUgeHtOyiE+WeOOjY7lJoJi++y3UfSdySSS
	W1RZyUIqg1A24g2Cy6oBarRDZdzeZtPyzrPvHyBi/nVJzwAeuFkAQL49SvhDIg==
X-Gm-Gg: AZFdTZcBxpTj2Sc1c+PYGcZpFfCSMEekl1ZzdBaeHQuIZmI6hC2nx01g+jh0jsSIff3
	tdms23C5LVKvTpY1FJ1A6f+PHZOnNduVoGm0sAIJnMwryte0eRpFL3YOPCE0UpIDI3pZt05db2u
	W6SV/bApZOgSfFc8uo0HDfbfqPJm8lSV6KAnlsHT5fJOjVa695Rrq0wy1S6PvK3OKZiDsoITkxp
	azV1VR9HJVxaT2Aej/oUww3gsJKdzpc1reij4/P/zocokZ9umXpltbGJ3AdxeLhf/0IZZOtm03D
	RnQuATMUG6ETzEllIsjX4xWiTYAJ2EeKa3o/wD3laY3l1s1W8zf16+YWiqbmMQnVD/FsCDmJ3Uj
	fP5roBoVgkk1yoxaoHLm6Ga0qBN59rpaYLwUdXKAs6AyyJs6tR35CxxuIXFtOf73rMaQmV4gTgO
	6VmfYSaAaRDYetcfOrwxeK6lc5ybIRf/zpi0lpOpRu8ZetYQUR3Ib3WVjizNZaeUvHQc3AuLw/L
	fSh6cpcv/dGraUaSrRIooLz2qzV0P84JDJ50pV3O5ajqadRiDUlpZfkDlP25I0OFfXXWlwFZbVG
	k+XFB3eRlx3U0IoqddpNWqjpJA6Ye4JytcJVjNskwrBWiOPoTLVN2oxo1rsto2l3W77cPD6aAg=
	=
X-Received: by 2002:a05:7300:2302:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38b145b171cmr8898951eec.0.1798076603981;
        Wed, 23 Dec 2026 17:43:23 -0800 (PST)
Received: from localhost.localdomain ([121.133.58.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm57666079eec.24.2026.12.23.17.43.23
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:43:23 -0800 (PST)
From: Kitae Yoo <kitaeyoo777@gmail.com>
To: drbd-dev@lists.linux.dev
Subject: [BUG] resync never starts and IO stays suspended: Primary SyncTarget reconnects to a source that outdated itself
Date: Thu, 24 Dec 2026 10:43:17 +0900
Message-ID: <20261224014318.18468-1-kitaeyoo777@gmail.com>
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

a Primary that is still SyncTarget loses the connection to its sync source
for a few seconds. The source outdates itself in the meantime. After the
reconnect the resync is announced on both sides but does not transfer a
single block, and the Primary stays in suspended:no-data. In one run we
left it for 21 minutes without any change.

Reproduced on master 05370155e (2026-12-22; 1 of 1), on unmodified
drbd-9.3.4 (1 of 1) and on 9.3.4 with our local patches (protocol A 2 of
2, protocol B 1 of 1). A patch against master that removes the deadlock
follows as a reply to this mail; the end state it leads to is still not
good, see "With the patch" below.

Setup
  - DRBD master 05370155e and 9.3.4, kernel 7.0.0-43-generic
    (Ubuntu 26.04); the logs below are from the 9.3.4 run
  - 3 nodes: A diskful (node-id 0), C diskless (node-id 1), B diskful
    (node-id 2), 30 GiB volume with 5 GiB of data
  - protocol A, quorum majority, on-no-quorum suspend-io,
    on-no-data-accessible suspend-io,
    on-suspended-primary-outdated force-secondary, auto-promote,
    ping-int 2, ping-timeout 10 (1 s), c-max-rate 10M

Sequence
  1. A is UpToDate, C is connected to A and B. B is added as a new
     diskful copy and becomes SyncTarget of A (full resync, running).
  2. A is demoted. B opens the device read-write (auto-promote) and
     writes 4 KiB O_DIRECT|O_DSYNC blocks in a loop.
  3. Drop all TCP between A and B for 5 seconds (iptables on B). C keeps
     its connections to both.

dmesg on B (Primary, SyncTarget), trimmed

  39:16.543 role( Secondary -> Primary ) [auto-promote]
  39:16.545 gen-obligation: MINTING(promoted) -> DISCHARGED(promoted)
  39:27.557 A: PingAck did not arrive in time.
  39:27.557 Would lose quorum, but using tiebreaker logic to keep
  39:27.557 susp-io( no -> no-disk )
  39:27.557 A: conn( Connected -> NetworkFailure ) peer( Secondary -> Unknown )
  39:27.557 A: pdsk( UpToDate -> DUnknown ) repl( SyncTarget -> Off )
  39:27.557 gen-obligation: DISCHARGED(promoted) -> ARMED(peer-data-lost)
  39:27.559 A: pdsk( DUnknown -> Outdated ) [far-away]
  39:27.569 gen-obligation: ... -> UNCONFIRMED(peer-data-lost,completion-decided,materialized)
  39:27.569 sending new current UUID: DFE03F74DFA5E41B
  39:27.611 gen-obligation: UNCONFIRMED(...) -> DISCHARGED(...)
  39:27.611 rotated data generation confirmed durable in a quorate partition
  39:31.218 A: drbd_sync_handshake:
  39:31.218 A: self AC98849DFF0192F0:0:0:0 bits:1363509 flags:2124
  39:31.218 A: peer 6EE9C7ABB51F5104:AC98849DFF0192F0:0:0 bits:1363226 flags:3120
  39:31.218 A: uuid_compare()=target-use-bitmap by rule=bitmap-peer
  39:31.304 A: repl( WFBitMapT -> SyncTarget ) [receive-bitmap]
  39:31.305 A: Began resync as SyncTarget (will sync 5454036 KB [1363509 bits set]).

dmesg on A (the clock of A is about 4 s behind B)

  39:23.559 B: PingAck did not arrive in time.
  39:23.559 B: conn( Connected -> NetworkFailure ) peer( Primary -> Unknown )
  39:24.066 disk( UpToDate -> Outdated ) [lost-peer]
  39:27.728 B: uuid_compare()=source-use-bitmap by rule=bitmap-self
  39:27.758 B: repl( WFBitMapS -> SyncSource ) [receive-bitmap]
  39:27.758 B: Began resync as SyncSource (will sync 5454036 KB [1363509 bits set]).

State 90 seconds later, unchanged between two samples 90 s apart

  B: role:Primary suspended:no-data disk:Inconsistent blocked:upper
     A: connection:Connected replication:SyncTarget peer-disk:Outdated
        done:0.00 out-of-sync:5454036 pending:1700
  A: role:Secondary disk:Outdated lower-pending:1685
     B: connection:Connected replication:SyncSource
        peer-disk:Inconsistent done:0.00 unacked:1685

debugfs

  B, connection to A:
     resource->dagtag_sector: 8288
     send.current_dagtag_sec: 6239 (-2049)
  A, connection to B:
     last_dagtag_sector: 6024
  A, in_flight_summary, peer B: 16 lines like
     dagtag_wait  1000  0  0     40  ResyncRead  174347
     dagtag_wait  1000  0  8240  16  ResyncRead  174341
     ...
  B, in_flight_summary, peer A: the matching ResyncWrite entries,
     "ready-to-send"

What we think happens (line of reasoning checked against master 05370155e)

1. B is Primary, so find_current_dagtag() (drbd_sender.c) makes every
   resync request depend on B's own resource->dagtag_sector, here 8288.

2. A holds each P_RS_DATA_REQUEST in dagtag_wait until its
   last_dagtag_sector for B reaches that value. It has 6024: the writes B
   issued between the cut and the detection of the cut never arrived.

3. A's last_dagtag_sector only moves when B sends P_DAGTAG, and B sends
   that either in front of a mirrored write or from w_send_dagtag when
   drbd_should_do_remote() turns from false to true (drbd_state.c,
   "if (!did && should)").

4. drbd_should_do_remote() is false for a peer disk in D_OUTDATED. A is
   Outdated when the connection comes back, so B neither mirrors writes
   to A nor sends its dagtag. dagtag_reach() on A returns DAGTAG_WAITING
   forever: the connection is up and DAGTAG_STREAM_GONE is not set.

5. B has no UpToDate data anywhere (own disk Inconsistent, A Outdated),
   so it is suspended:no-data and waits for the resync that waits for B.

So the dependency is taken on a write stream that is not sent to this
peer. On master the numbers were 8656 on B against 6368 on A, 16 resync
reads in dagtag_wait, unchanged after 4 minutes.

With the patch (master 05370155e plus the change, same test)
  - find_current_dagtag() takes the dependency on the own stream only
    when drbd_should_do_remote() is true for that peer.
  - dagtag_wait stays empty and the resync runs to the end (556 s at
    c-max-rate 10M).
  - It ends with disk( Inconsistent -> Outdated ) [resync-finished] on B.
    Both disks are Outdated, B is still Primary and still
    suspended:no-data. So the deadlock is gone, but there is still no
    way forward without an administrator.
  - Control run without the cut: 5676 writes on the Primary SyncTarget
    during the resync, online verify 0 blocks out of sync, all writes
    read back on both nodes.

Getting out of it by hand (without the patch)
  - On B: drbdadm resume-io (fails the waiting writes with EIO) or
    drbdsetup secondary --force.
  - On B: disconnect and connect the connection to A. Without this the
    old ResyncRead entries stay in dagtag_wait; one run sat at 31.54 %
    for 20 hours. After the reconnect the resync finished in 30 s and
    64 s in the two runs.
  - The resync then ends with both disks Outdated
    (Inconsistent -> Outdated on B) and no UpToDate copy; opening the
    device returns "No data available". This is also where the patched
    module ends up.
  - From there: drbdsetup secondary --force on B, then on A
    drbdsetup primary --force and secondary. B goes UpToDate "[remote]"
    at once, but A stays in WFBitMapS with peer-disk Consistent and B
    logs "unexpected repl_state (Established) in receive_bitmap" (seen
    on 9.3.4 and on master). Disconnect and connect once more on B and
    both sides show UpToDate. Online verify found 0 blocks out of sync
    afterwards in every run.

Questions
  - Is dropping the dependency for a peer we do not replicate to the
    right fix, or should the Primary send its dagtag when such a resync
    starts?
  - Is "A outdates itself because it lost a Primary peer that is still
    its SyncTarget" intended? B never had a complete copy, so after that
    step the only complete copy in the cluster is Outdated.
  - The resync from the Outdated source ends with two Outdated disks.
    Is a manual primary --force on the old source the expected way back?
  - Is the WFBitMapS / Established mismatch after that primary --force
    a known issue?

We can provide full dmesg of all three nodes, the debugfs dumps and the
scripts, and we can test patches on the same three nodes.

Thanks,
Kitae Yoo
