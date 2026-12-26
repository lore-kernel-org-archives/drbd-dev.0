Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324907;
	b=fAoeMBUpI7+IfhD/+Qk3EBr5PrOJHCHhqsLvv8dbQD/bjJ7yPrzRW8hX6Svrsa6Q2SVS
	 DCjlXwSrnnT/LMpjnGE+8LgfENWHpJucFMqAJZdySoianwMpnRUT1lSHJHf0S5F+Rmksi
	 a/WrMVxTuqrp7fX7f6yaamLf0zQ3KnZZgoxrix62EeHS9R6LsFmzJPZ+QgKB9H0D+ATKY
	 6mfMQLnrkwwYhOs/MpBLa7xdzOAxmFjxiKy19/yHC3U0/eNhsrDBtqgbMEGhq/K7+jUbB
	 lKzs/ptHmQtu6f6D/Ukmoinj/iV7n64PXwTkZ9cTwZCIcxpshss1pSEo0Vod2ty221g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YCiXSNLBg6PQ+J4sbCU9uKFSoe+E0o0I5bk06MD2vCI=;
	b=nRMSfeusXsbJsu8K0IVS03IlTOWiNxLWVd7siUV7WRcMJM/XcpyS/M262O8fKTz6P0lr
	 asaoFbQa4NYzZRlPqegvvi2oDh+492YEBGgqWi65OOGJT+lxLcLYXo5yElRKP/PPeQ6Jc
	 x9DEuOoHmge6gvsQMfXhOUs2yamW8AkWvP6m1aTaWIHl5XqW6hbPpPneSlCrhklYh5ZPJ
	 OLvNjTtRK8hsfXN1MWv7RF6faSWhV7rNVQRCPUoLuG0QC890xUQvKnCBW3K+341XL/acl
	 F9xDw051IFOW2XpwzhdDyCNeQBIok6O/UvKrwJvZhOo5ogpmG6p5l7xYuS5u2hYEScQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNjtzt3V;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EA3606A320
	for <drbd-dev@lists.linux.dev>; Sat, 26 Dec 2026 22:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNjtzt3V
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f15e363f36so834465f8f.2
        for <drbd-dev@lists.linux.dev>; Sat, 26 Dec 2026 14:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798324905; x=1798929705; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCiXSNLBg6PQ+J4sbCU9uKFSoe+E0o0I5bk06MD2vCI=;
        b=nNjtzt3VGaYMZELXrAj/BPDXNVV3lXy7PKGf11V4Mrn+pGCCQ6aJJigB40qgzsFZuy
         JIWQWMzDUvAcvNOsm5TCOW6T0gtX3BCPYMXXYcxbp2/JbYGi49JIaW01M2Xy/uzFrs2W
         YoSifbK6in2kfZ/MqI7ovALtmOqNDGdetIo1+xD32t7NS4Kn733tfwRgps8orYVAs/Dj
         qDT8PbDvD77Lw4SLx5H+z2xQ2yT4oUESE+l5/FzNbhvJZVOI9PWf7ujmT7f9jbsTzQkq
         kULSa1bd1gtkR8sgE3NMzV+23x8Pj1Y0kM9pmjUMtiOP3xVka0LA6a28uB5iT2+xhzsr
         nm1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798324905; x=1798929705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCiXSNLBg6PQ+J4sbCU9uKFSoe+E0o0I5bk06MD2vCI=;
        b=q3o7Jkmu+1VRhpNFGsxDqk3dj7FV924aJI9C3tpIy1HnBEfqzK1u6z42RBNpvsfOGi
         xeUAQkr0XMLER0VsLT/LBdikhl9y2IEjYKX2E70GEdFhiMZ0Fb3RR/a8tLb4jUHIhomd
         wcDH4HW65obMExQV8ktAu2eqTtS0OdyDJ4k+n0n1vKwvbE+fwMSyJIAZXDoWN96y4F0W
         lFBXG4sWmpzWywFpeBW8YBBfbDJulyvM37T6hJtI9TYaiHMId2dhtY9vnOPPuMkKQOq0
         V6pf0+AHgxFjy82Ov3hMSe6K5j/ydjYA4L+/2A+/y0+PdcVYuBFGG23cqWH/DN/CyCYq
         aZSw==
X-Forwarded-Encrypted: i=1; AL+hErGsjV0txCO4/Fp3pRqr3JNCcA+Z9LXsKNvmUCj9H5eE7cCJANOj4mJSTuGswx0+YtpQpnRyguPoAg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2HzYKunxNtwtl4w83WmTxoicF5g6jpk6cT5Bq/V/1yA2rhsPS
	8nDvcANYsFzKvdvNOdgj2W+lW39KtlT+Hz/iE5npD2KeAj2dwUalMjFd
X-Gm-Gg: AZFdTZfyGLc1aFYHdqN4sRdawmXbZUWXDtbIIg6kipZbTcSFyKAtsMgumLKDRlGBVSD
	xxumT3Rjcx0H/fE8ifNSDRCbCszRLVvICNGOPXwGDmAZbUBeo3EZzhaDkFJj0rdWWazl0rFljUG
	C88Zw0gmyHUkAyx5N9EyFUlaDNYuibr0qIO5pI3BDYQu87CRSAcOLrR1TaK7EJSL4CoCsRgGxmX
	Ou6pSC+H9n3KobMVe5mZA5xd1I5s0iV0pPcdcufypKnSfPKmfBYHCVIdtMu5STtaWGAc4/YZyS9
	+v0BeKqccabMoJD+w5CT+Y98WgcRmUMi4XebIFp1mkCpK8VfHilpgmQ2VSknADL9J50jrkCgSQb
	Rl+e4G1HSjFZfif8yh0fuKUWRY/U3ddnZx/w5B+6/xqxpyM7fV2hcG7y7dwJ4lq5q+X9Ifu4LJh
	n7h6V03tCpoEoF8NZ5ACZQgIzlaw7t69ousp6HGBZtp8DP9lTDe7wP1Wh0CdrZ+bpCzTgxeIRfm
	YookFd6nXM0sn0iLvvy5yOEv1EpRjvbpnp6J2VU37I6iWpWV+7bOyJQMv/dVaWLf/NWxt7YkzYu
	lBhctVTU/5dP/q+734218EN7UFFY9rmv1Twuc9onPtY=
X-Received: by 2002:a05:6000:2c0c:b0:4f1:4fa6:62b2 with SMTP id ffacd0b85a97d-4f14fa66482mr14576776f8f.20.1798324905513;
        Sat, 26 Dec 2026 14:41:45 -0800 (PST)
Received: from beelink ([187.40.48.200])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm47867978f8f.12.2026.12.26.14.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:41:44 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org
Subject: [PATCH] drbd: reject a Negotiating peer state that comes before the UUIDs
Date: Sat, 26 Dec 2026 19:41:23 -0300
Message-ID: <20261226224123.1682694-1-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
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

receive_state() reads device->p_uuid[UI_FLAGS] when the peer reports
its disk as D_NEGOTIATING. device->p_uuid is only allocated by
receive_uuids(), and nothing makes the peer send P_UUIDS first.

A peer that completes the feature handshake and then sends P_STATE
with the disk state set to D_NEGOTIATING, without a preceding P_UUIDS,
makes the receiver thread dereference a NULL pointer:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  CPU: 0 UID: 0 PID: 4072 Comm: drbd_r_r0 Not tainted 7.4.0+ #1
  RIP: 0010:receive_state+0x14cd/0x1780
  Call Trace:
   drbd_receiver.cold+0x5fc/0xa95
   drbd_thread_setup+0x142/0x240
   kthread+0x3cc/0x4f0
   ret_from_fork+0x300/0x850

When no shared secret is configured the packet is accepted from any
host that can connect to the DRBD port of a node that is waiting
for its peer; the source address of the incoming connection is not
compared with the configured peer address.

Treat the packet as a protocol error and drop the connection.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
Testing (QEMU, base a79543c10b20, KASAN; a user space peer that speaks
the DRBD protocol, no shared secret configured):
 - without this patch: the Oops above on the first P_STATE.
 - with this patch: 5 boots, 2 attempts each; all 10 are rejected with
   "peer is Negotiating, but sent no UUIDs", the node goes back to
   WFConnection, and a well-behaved peer then connects and reaches
   Connected, UpToDate/UpToDate.
 - a well-behaved peer alone: same result as without the patch.
 - W=1 build of drivers/block/drbd: no warning.
Not tested: a real DRBD peer on a second node, and a configuration
with a shared secret.

Not covered: device->p_uuid is also freed and cleared by
drbd_adm_attach() under req_lock, and receive_state() reads it without
that lock, so an attach that runs at the same time can still race with
this read. That is a separate, older problem which this patch does not
change; I found it by reading the code and have not reproduced it.

The DRBD 9 rework that is in linux-next replaces this code; the patch
is for mainline as it is now and for stable.

The test peer is not included; I can send it to the maintainers on
request.

 drivers/block/drbd/drbd_receiver.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 4869434..1495ba9 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -4244,6 +4244,10 @@ static int receive_state(struct drbd_connection *connection, struct packet_info
 
 	real_peer_disk = peer_state.disk;
 	if (peer_state.disk == D_NEGOTIATING) {
+		if (!device->p_uuid) {
+			drbd_err(device, "peer is Negotiating, but sent no UUIDs\n");
+			return -EIO;
+		}
 		real_peer_disk = device->p_uuid[UI_FLAGS] & 4 ? D_INCONSISTENT : D_CONSISTENT;
 		drbd_info(device, "real peer disk state = %s\n", drbd_disk_str(real_peer_disk));
 	}
-- 
2.53.0

