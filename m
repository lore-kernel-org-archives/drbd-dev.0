Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000417;
	b=F9sVy0hHIwL+EqyQQopwKMGPXh5HcWC+5ePCHWXG61Bx90I2JopVoCVfb8XSwFmjmXZg
	 pR4rPsoMrOb+rJxxmo8hjChp3p0x2VhnRp4Yy4pEehMvM7u79oTeQJwAKHeUXF/wb+iCA
	 BbJbqeb7BMmh3joiSeXGxMHKiTohE8SmES4BkERbHCStu8q1lG0MpAYWBBEWFrGu9xjIf
	 fgr+yeaJxVVuX7q0Gpm/8dY6272kKDiwdAjZQUb/WCY4FT3EcrfGlM383I6pT1K6LaE5y
	 6lyskmZ85EqCTZSzbErWcMz9WHzKcIBO3BwQeZK7Ysp3YdlM7GA3rckjHFqAezFOqMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
	b=y9nsPZFOMxP9ry+FfjBzkE7rl+M9x53f+ui2POuZUbilcdXp+bmMs7Fmap6mTc4kGM04
	 Tx6dmY2y9Iyzbmj15+25ZQxKjsmnrmpkixYkPAol4tsbaiLnbAFlqsvdWoD7NP+3AtKEC
	 074pjfrGpuRZw4Gme8i5arMZERMF0STW/fqcAikP4pV1eBiFj0rwLu0nCNe+tfaevWwxQ
	 4gjrWiD8KkKEnvATmdKNsx8csQb7eZ0quOHivvLqSIpO842ok9dRKULW8xKOQ2TiKBnk9
	 e+ROdtmxyamQAZLSSVlzkrVzOzlDDmG8eKYqk1+a+5k/mxERH+e2D5y+xKTVuq7n2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=KEnNKYAO;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B13606A692
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 14:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B13606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=KEnNKYAO
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so617412f8f.0
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 06:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000415; x=1797605215; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
        b=KEnNKYAOquvSTq6tZnGzncCWL4bV+2mB+UTfW/8psPldkhadGJuZlVvImW9y23TXba
         VAe0EtzTJT/KSbB+ERKJZiKJfJX21KIE5dj8rCSQwLjZOC4bnmHvWrXm2pMSBd4kOlhh
         dOjeQcqPZf0D03DdDC5/Oi6K4aSoGaTwzBXEZSJwWm4ssmBU5usr7U0tTrUZOEdHyRiM
         wYd9KRkElE1w+fO2/DKrW+dXeB9EAY0fux6VwpgIhNSiSs9ik1xTUVK4nHCVSOg3dF9L
         2YMFvvgYqaRvQmmkQdYD0zKeMahSxYc4YczFMdMESdCjhKMi2XZ0qh226FmT4Q46BttM
         f0Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000415; x=1797605215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
        b=mLHfvn1a/Fz3vgxsi26uNYq+g5lE8gw1pAOEUrI15Bx1Ml7k6OLXICHqY9Z0oTwJae
         W30QTKHBMMSpYKhfzDF8nBhOG6/HJUuHhFkH9pavWndaAR+ulKqXaylHIt5FYjLo7nJ+
         jHLHL6yqdCRoIGX1xms9D/AxkSID3Rfr4l+e24DmKfVYC+o7gkPBOA7wnlr8Nf9PpW3b
         cueJoLRQpsTnnvQeOafkb48RAB/2OF5KFS/CHrdWjkRjvKhXSAjdb1HXaq8yIrXQN2MY
         yFq95O8FzI8hp2noIhfD5yezwcaGrvBVVOMpW++AFR5jiJBQWsXPsmFgjJdgW8tbu+2c
         eWLw==
X-Gm-Message-State: AB4q+uFZxsiUu4E6n6PR19qUdH0aLYpq8xAxCVNs/iL67kdSn62vjD4T
	LgjNGtl6BqXfMwM+SAT+K6/EpnGNQ1fXVzSK9HRBvVxnryEn/UG+xC2wsJfxG9OT1oXEFPyvLy+
	bYzXtIeA=
X-Gm-Gg: AZFdTZe/Ulau0HO1uIZLZBLKWBR857vjTlK8HSrl5gxjdDor6I3GvTMxN1qbX8g2La1
	lgTkZFo5st3xrveJyjneMSN8zn7y3TxtGSa1J49yeGXjy+ivJdkb6JxBvUsdcbRgxS/8ftPZKzV
	bn62esjzOgKAruWsTX/qBY062QCO+5tQbRRk5GBY+QsPDaGJYXZzBAihLFp+mETK2qJpwZOuPAk
	lmLCnBeSYpabewPyVbJ8sk2bMlPMDyjebEYuqLMbO+sjd7PWOrimLw2dul3HRADPLh+SJ6ah0PZ
	VUTUgqhaGzu070n1e5QvUC3VXGdHAIgsgMBqjtU21s341VVlEEbnw/4NXNgj3r0w29Z8tx3XQnD
	+VCgr2Q73JTdnjqGz9XgoigxR9krsI5huLmUY1LSBuZx/hckccwV0Br1D6rN7ubi0Yxncl8G1Ck
	IvQlACXvXl0EfbmxomsVx8kvROaSu2GL61JmlUpHcX6rr/h3oohLJPIQ27Uo4U8+BDzdyDZ0RCe
	PdBCMMn7u8hYJS+k+gqpT0fUg8ZELbRXp4ujI2noDyDe/rPANiSNZ5OdmCPEe9+n/hk0XSwnVdu
	jP5MgLjqRjo+mmKZG+roel9NoKfaa/kpkQJ2DgCC70mrL4IhJeXZzyV5P1q5mJs0IOTannuVDvN
	Oz9/dWP4R4oSxdaqe2CP4Vxhqg+Ha9g0ITQ==
X-Received: by 2002:a05:6000:24c7:b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4e33ea6bff1mr5254136f8f.23.1797000415210;
        Fri, 11 Dec 2026 06:46:55 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:54 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:52 +0100
Subject: [PATCH 2/5] drbd: reject an out-of-range offset when decoding a
 compressed bitmap
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-2-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yehyeong Lee <yhlee@isslab.korea.ac.kr>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

recv_bm_rle_bits() decodes a run-length-encoded bitmap from the peer and
accumulates the bit position s across the runs.  The bound was only
applied where bits are actually set: a clear run advanced s with no check
at all, so a peer could leave c->bit_offset past the end of the bitmap
once the bitstream ran out mid-sequence.  receive_bitmap() then carries
that offset into the next packet, where the plain-bitmap path computes
c->bm_words - c->word_offset, underflows it, and hands the result to
drbd_bm_merge_lel(), which only WARN_ON()s an out-of-range word offset
before reaching bm_word_to_page_idx() and its BUG_ON().

Check each run against the remaining bitmap before advancing s.  A single
VLI code decodes to a run length of up to about 2^56, so checking after
the loop would leave s free to move far out of range (and in principle to
wrap) in the middle of the sequence; bounding every run instead keeps
s <= c->bm_bits as an invariant, which also means c->bm_bits - s cannot
underflow.  The set-run bound becomes redundant once that holds --
e >= c->bm_bits is exactly rl > c->bm_bits - s -- so drop it rather than
leave a check that can no longer fire.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Suggested-by: Philipp Reisner <philipp.reisner@linbit.com>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 37ede990e714..c6185f563dde 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -4538,12 +4538,19 @@ recv_bm_rle_bits(struct drbd_peer_device *peer_device,
 		if (bits <= 0)
 			return -EIO;
 
+		/*
+		 * A single run can be up to about 2^56, so check it before
+		 * advancing s: that keeps s <= c->bm_bits throughout and
+		 * leaves no way for s to wrap in the middle of the loop.
+		 */
+		if (rl > c->bm_bits - s) {
+			drbd_err(peer_device, "bitmap overflow (s:%lu rl:%llu) while decoding bm RLE packet\n",
+				 s, (unsigned long long)rl);
+			return -EIO;
+		}
+
 		if (toggle) {
 			e = s + rl -1;
-			if (e >= c->bm_bits) {
-				drbd_err(peer_device, "bitmap overflow (e:%lu) while decoding bm RLE packet\n", e);
-				return -EIO;
-			}
 			_drbd_bm_set_bits(peer_device->device, s, e);
 		}
 

-- 
2.56.0

