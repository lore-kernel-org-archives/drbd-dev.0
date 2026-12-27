Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332759;
	b=2bQ6QbJH/fiVUC4uQh/fpoKhv6PuIbbX/U38TbrF17QOaw0K7Q7GzfZzsXGhwvuAvOsd
	 fcvom5kROtMu/snA2fYFRghs+lxENShjQCGY8TpjXe8ZljcXAeUiffZPEtPu8Hhv4mJZG
	 P15sb7TXOsDzqR7KrGlPzW6aAbOWkuBlSuE95lhjPM25MKXoTtb3rSjWeAj1f3YAYjara
	 r6TarA4twJQRdTeD0CRrxTqUT5CTuMuxac6IO6ebJeEEEhw66I33/CMtR/CUfSrqYch39
	 be4V2Yn0l+9nMSdCpF5qSL5p5yEjO2ZpRD+lvOwam8A0cCJWlfTjFPsPKAlaW9qNFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5WMRd0r5w3O13+kAL+yhjSxhr55z6Qn6pI+f6lkxsZA=;
	b=c8A+9+eP9kBftcZbwn+1yZFuE/zxQhxST6bgSOS5p/t4hsCTwlkZDjHh4LN8KSWMA/3d
	 2qlYRbELNlvvSYBZwLAYe45DY2EYkxgrkIYRrdgfqZjpfmHI6/fpsk7pYuxI/rw6/cZy5
	 BVWuwEPYHOgyz177hNjZKcxXtzL5dh8uXsFxRKMyU8mAopDyhjgycl6nbo5tnIwu6rZuf
	 iBnWNtsKVGHEQM6dta0Tk3jzJTRBGth2AXChxm3f/Rvcz0WvFsvGQz3tEQkByRiwUa9zl
	 Cd0mfVa6vd7cqbnlAEZNLnHT3zRz9se3cz8nlc5dnZkqSBBDES63CLWAjVTVivFborQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOm8DUhD;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB966606A31A
	for <drbd-dev@lists.linux.dev>; Sun, 27 Dec 2026 00:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB966606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOm8DUhD
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso893347f8f.3
        for <drbd-dev@lists.linux.dev>; Sat, 26 Dec 2026 16:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798332757; x=1798937557; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5WMRd0r5w3O13+kAL+yhjSxhr55z6Qn6pI+f6lkxsZA=;
        b=XOm8DUhD7BHdAw8+WN02scylxK32GYEnfX6bZKqJJ9J/UCLb2sIJ1j6TQyaFdT+YEI
         uFX3HNrLA3xgMLzXQWrdZ1QWOVwWZRvPpypIwLH3vqHmH8ybXM7wNDQhdtiqDye09fCi
         Mp8mt0+xLnM5KxLLaQyrA5D1iY+6F+1yyc8ZXWNFc1EwaxOKsW2/pN5LD8TKEHQRHz94
         gyqQIrPQ9n8HgAYb+IP+h+GYy8oBo4uCHsH+mpFOExIFZaifN5pn+LSsiFFP6uLQMQ6N
         9y3GTlecCq7lnp8sOIMdCYz/s3NT8SyiIG4KmDOQBOAusJgvB6zSkr3GIe/Az5DSie10
         JlvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798332757; x=1798937557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WMRd0r5w3O13+kAL+yhjSxhr55z6Qn6pI+f6lkxsZA=;
        b=ue/BANFCIJusabrv/L+ZvNeDFJC0kNK8OSt7Kth4fBgCO/68Uyv2X4DolhAtMzp5fc
         t2n07hylK9PBd25j0KTkC/ZXPkS5h5eB9XmEB+5leS8kB6lE5SII7AkDzBeWB6XogTe8
         Svaa3hgKhxGv0SR6LttV9ZwsyS7t6Dx+pf6RkEPddHeakw/vdIlTXllrPS/VAkcuDVl6
         HJqq1KN4/mofHWe2h7igUVonZrR5v0a6e34vTdnY4OGnURy+glM/gKbskcU3H/+83tPT
         2nM8m78foVFbnPKtnu7TgHWuzLhCdRVOgxybbCgDA1MYvagSkDXlrK4VdegrnudJf8Jw
         u1DQ==
X-Forwarded-Encrypted: i=1; AL+hErES6ws1ydw1l6Vo13710mU6HHv8di+VOANkRBWqVxJc3ycIpMILmnUhPkRLGcUvFkTluO6Lq2Fzmw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGB2PSp6Pk8/VVigYpjs130Nti2z9cVEceVseGw1pEb+ybTDYl0
	0ZwWsP1DDJNeo4GOH1dQk1sJIXxHnkFrOga4jGKahIgy/6g0PDm21lyp
X-Gm-Gg: AZFdTZdIxXvbI6nVc8S0wINOK9XLZTzBA5dagpVWcddecxAda3gg02iDC34JNr8l5/f
	+AzLyVJfYQmBtKIIB/I/MaEX/NwBdEsFdk8YYlrYkyn/JgshaeCPrM532NgJkJcHn02caERk0iE
	xp2CysLXfMPhRN7lfZfYIdZDjr8vaVIQdsWj5OwqBgSSw0a4pkkd4JRZ52kGwT66CypJlXN+97n
	IaCiNC1zlJao9ttAl44L+tgw7GDvK6FXyWIkFlkLmtEkEWn6VpSkikbOjxLNotTh2wMwzfs1U45
	DES7wubn85PhCzKXLGL3YHPvVRVAqbIOHZr6iZ1Jb/uQLk/i3Ggj1VEgb65AKyamMBc6YYjoq5l
	wgmkHq03/MNZMrlgR2eLG32/PpGZqVNClPCwMsHz3j+F4xwRPl2x0Zm5VyUlrJ70/qfA1B+rq8X
	Ew16nNfE4PuNnNBA8Tjl06sjjVq2BxLHaLQ6kFf3IhkRiM3GbmQrxxOCiv4xCpqWvO7PyiDFr4q
	RJ+QQau7luj/uN2OBfvcO0GGmOFkmQkfJyoR8h8z8Nnwk6Ukl4PolT+DUkQouiRrUkhpsC4OS8n
	N4L8E9NAesP54Q3wiXHLBC54Gq/cnM8Y51/jeQ5f46r5hknR5p08zLuvG0RKAQ7V
X-Received: by 2002:a05:6000:2485:b0:4f1:4aaa:a361 with SMTP id ffacd0b85a97d-4f14aaaa515mr16612491f8f.7.1798332756822;
        Sat, 26 Dec 2026 16:52:36 -0800 (PST)
Received: from beelink ([187.40.48.200])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm48356461f8f.12.2026.12.26.16.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:52:35 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org
Subject: [PATCH v2] drbd: reject a Negotiating peer state that comes before the UUIDs
Date: Sat, 26 Dec 2026 21:52:27 -0300
Message-ID: <20261227005227.2027811-1-qwe.aldo@gmail.com>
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
its disk as D_NEGOTIATING. device->p_uuid can be NULL at that point,
for two reasons:

 - it is only allocated by receive_uuids(), and nothing makes the peer
   send P_UUIDS before P_STATE;

 - drbd_adm_attach() frees it and sets it to NULL when a disk is
   attached on a connected node, because the peer is expected to send
   new UUIDs. If that happens between a P_UUIDS and the P_STATE that
   follows it, for example from a peer that is attaching its own disk
   at the same time, the P_STATE finds the pointer cleared.

In both cases the receiver thread dereferences a NULL pointer:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  CPU: 0 UID: 0 PID: 4072 Comm: drbd_r_r0 Not tainted 7.4.0+ #1
  RIP: 0010:receive_state+0x14cd/0x1780
  Call Trace:
   drbd_receiver.cold+0x5fc/0xa95
   drbd_thread_setup+0x142/0x240
   kthread+0x3cc/0x4f0
   ret_from_fork+0x300/0x850

The first case does not need a cooperating peer. When no shared secret
is configured the packet is accepted from any host that can connect to
the DRBD port of a node that is waiting for its peer; the source
address of the incoming connection is not compared with the configured
peer address.

Treat the packet as a protocol error and drop the connection. The
nodes then connect again and exchange their UUIDs and states from the
start.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
v2:
 - describe the second way to reach this: drbd_adm_attach() clears
   p_uuid on a connected node (pointed out by the Sashiko review of v1;
   reproduced, see below)
 - reword the error message so that it does not blame the peer
 - no change to the check itself
v1: https://lore.kernel.org/r/20261226224123.1682694-1-qwe.aldo@gmail.com/

Testing (QEMU, base a79543c10b20, KASAN; a user space peer that speaks
the DRBD protocol, no shared secret configured):
 - P_STATE with D_NEGOTIATING and no P_UUIDS at all. Without this
   patch: the Oops above. With it: 3 boots, the packet is rejected, the
   node goes back to WFConnection and a well-behaved peer then reaches
   Connected, UpToDate/UpToDate.
 - P_UUIDS, then "drbdsetup attach" on the connected diskless node,
   then P_STATE with D_NEGOTIATING. Without this patch: the same Oops,
   3 of 3 runs; a debug print showed p_uuid valid before the attach
   and NULL afterwards. With it: 3 of 3 rejected, the local disk ends
   up UpToDate and the node reconnects to a well-behaved peer.
 - attach, then P_UUIDS, then P_STATE (the expected order) and a plain
   connect: same result with and without the patch.
 - W=1 build of drivers/block/drbd: no warning.
Not tested: two real DRBD nodes. The test peer fixes the order of the
packets and the attach by hand; I did not measure how likely the attach
is to fall between P_UUIDS and P_STATE of a real peer. Also not tested:
a configuration with a shared secret.

Not covered: drbd_adm_attach() frees p_uuid under req_lock while
receive_state() reads it without that lock, here and again further
down, so the two can still race. This patch does not change that; I
found it by reading the code and have not reproduced it.

The DRBD 9 rework that is in linux-next replaces this code; the patch
is for mainline as it is now and for stable.

The test peer is not included; I can send it to the maintainers on
request.

 drivers/block/drbd/drbd_receiver.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 4869434..3277250 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -4244,6 +4244,10 @@ static int receive_state(struct drbd_connection *connection, struct packet_info
 
 	real_peer_disk = peer_state.disk;
 	if (peer_state.disk == D_NEGOTIATING) {
+		if (!device->p_uuid) {
+			drbd_err(device, "peer disk is Negotiating, but there are no peer UUIDs\n");
+			return -EIO;
+		}
 		real_peer_disk = device->p_uuid[UI_FLAGS] & 4 ? D_INCONSISTENT : D_CONSISTENT;
 		drbd_info(device, "real peer disk state = %s\n", drbd_disk_str(real_peer_disk));
 	}
-- 
2.53.0

