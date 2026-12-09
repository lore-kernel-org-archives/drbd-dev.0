Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816017;
	b=Skv5HNB/UO/hxhMO/709Q4R+ebuyB+pYicB2m2pSJseZoRlLm5IgjeWgqLczHSKhid3P
	 JYMf13m5rPM9Tb/hx+kkZhYnHnSK0keaow7zQd3w71qYu1J2keK/agqWm/0xv8TSqU85A
	 mSK9MEhThg4T5MUZeTlgWsG0Ess+G708tFxAjM73w8SD6i3UUZ6AqVp5XuvIiFaPR8jei
	 RdfBapl6Oa7MDT7Dqf8cIDpperIIwKnaLBZs01mM59LFBdaxIL2sfG7cabLOp09byWPi8
	 IeFwi+odJMGqpHMhWFxRILVZc8c/RQVb6St4kZZw8jvYTUDOOSJ5f5U2496FuLoObqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
	b=ltTD6Im20ddGmtbIHpf7Kr7nLXxM32hfpS9QpKmjtPjBBuultz0mNIElLKpJyUtRzE4p
	 i8DJrOSRfasSBP0QgVWsCXMahqG7Mv2gQxLNJw+NDBVyda+/Vpqo8G7LY7MuRCkJ8beA2
	 /yC8et2m0ku24yq+98JigXdVKmAmjm4Tm/7dWuOWiopHKJa94E/s2tmO+CBEDF96qWJJ3
	 YB47SwolOmavOaqwPLQtvx343I193K2KsafFRCW9xo109BsSiwHydo4xFj72rDamdkoaT
	 fnRPoHBYL2nkAQjWLerbVhR1WETUfSq/2EzkUQc4Byp+wCrVNcvHj9THzj8IGpr6oGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=AUYySU+K;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBEA606A68A
	for <drbd-dev@lists.linux.dev>; Wed,  9 Dec 2026 11:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBEA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=AUYySU+K
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo635537f8f.0
        for <drbd-dev@lists.linux.dev>; Wed, 09 Dec 2026 03:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816016; x=1797420816; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
        b=AUYySU+KdBzHhqYmO4es+GNFcztdIUkizpYzJy11nlSljeeLVzYBYGt/wT4t3x+N8q
         mm1K1pLyzT83W/Jb8BuqWogmJ9KAikwnsXQXTVSTSuC2qd8fO7UZLYMtsdy2t8aqPZ31
         b2PiTK2MEiq8fq7U6E8IXZO6HiIstD+/kqE9Uq2STp8uFGPZTPwMI1luNFrdUPzXxdhm
         Kq+k68+C4u+VbrN5S5KNeI2WK3lzLR6A83V3E5Es55DeIQzF6U5SXO5PtNZ7C8gpiw7x
         uR/VKpw7uhBU3iJJhiTRLir5U47LNkkMpapIbRL2ddpW8C0xb2QzCQ646wW+wpEWXMt/
         xwGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816016; x=1797420816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
        b=xLHIlyXuLW28PkKY17s5Cd9cx2nAE/9tB784cCJO7VbMXoQSpCwRgkZMISScLuDjwq
         TaxVFf7jSzEzs2HrPySUNzMdAFlJNHxJ56ltYW1i7a3gXY/1yp3FhWcFZizGKY1Wf8l1
         CKqQRMt8Rg6mYgf7jPs6FxsISgTTGncQpYUx1Vwiv8b0Ze3QUZxjMdE17OsGMTVbKlm4
         KS5raE48F8Uozm/6MElkZED3CbstZn3r7ltDG6A8vsA9s4ceSccaH51vc205ori4VjTW
         QiPHD+UJYZ1qcZIMfrG598eHfKBu/sMrMahGcJuUNwVZpu/Eh/hOfFLiLOdfxtPUS3vr
         8F+w==
X-Gm-Message-State: AB4q+uF1i194lM8rQHI0zusADNRjuPS3oHrV+cwgnhQPupPAy4hR4A1L
	gA8k7S53LGuvTiNMR6Py6YokERenVN/P9p+2fvPqnuSwH3MEZ16jpzvj9i0QYGnyrCY=
X-Gm-Gg: AZFdTZdiJiuo30ifgqWM6ptDzYqFMGHJcttkKuoTDRDk7F7QgKckF/UovGwA2pYkhoe
	Mwhvg5aYSWZ5nVDcPRs1fOVfG5Exsvyrp0DrQ32qslq6EYFFSPVHWrBKUal0b3gPTw/VrTfflSh
	1e92NL8CvFTzymLar/7CRb8K28SdxzpkWEbVAP5oxcqsKiBCylPbDU3pmvzX4z1zFAGx98zOCWB
	ZTb44k2hLFfhdm6VQc6PtKO7/bxDsJsV2WSu2SkdsahUw8tGQXWOxY2fOB/T56ZAxzLf1F+y6uO
	j/IGSPX/6OL3mljc3MTr9NAj1i1mgORKQEjxD/Ga223CjWIaOj90FW0sNMZDjvDd9D1Sf3Wlaiy
	MvlNDwlCuOmMfp7jSRewhmoM+fPxANJ1RbixiC+crHB6+/XLpdR4dcL28qRTBzeTV7EMdjs8LwJ
	aT4xeRvu4qHWw3D79OzDkvL2hYUx63LXO+BSnVOO/sDGMAeH/8oQ/XWFUaDApzkeCjsJXi1QQDs
	hrtTInCNywOWYvcBQV6lcB2O01zf4MkQcONu2De2b2gWB/7CiUQPWG0pdtIRFvb4lDSscilwvrl
	KSSUIl0Z+GjQ+3Tm5eh+C0lBDXmf6Mb54YxP00T9ZSuamSuAYUEpiNPl+raX43pUzhyt7wI3MQ=
	=
X-Received: by 2002:a05:6000:200c:b0:4a6:4ac6:d94f with SMTP id ffacd0b85a97d-4e0484b817bmr4750339f8f.19.1796816015932;
        Wed, 09 Dec 2026 03:33:35 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:35 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 2/4] drbd: allocate the connection's digests after its net_conf is set
Date: Wed,  9 Dec 2026 12:33:29 +0100
Message-ID: <20261209113331.1837009-3-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drbd_alloc_digest() warns on the connection about a digest algorithm
outside the supported list. When "new-peer" configures such an
algorithm, for example "verify-alg sha224", adm_new_connection() calls
it before the new connection has a net_conf. The connection log prefix
then takes the peer name from a NULL net_conf, and the message comes
out as

  drbd r0 (efault): verify-alg 'sha224' is deprecated ...

instead of naming the peer.

Allocate the digests only after net_conf is assigned. The connection is
not visible to anyone yet at either point, so nothing else changes; on
failure, the connection teardown frees the net_conf as it already does
for every later failure.

Fixes: 5861e91284b4 ("drbd: rework the netlink core for DRBD 9")
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_nl.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 44c29bfb082d..1e879a3f72e1 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -5015,7 +5015,7 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	unsigned int peer_devices = 0;
 	struct drbd_device *device;
 	struct drbd_peer_device *peer_device;
-	struct drbd_net_conf *new_net_conf = NULL;
+	struct drbd_net_conf *new_net_conf = NULL, *net_conf;
 	struct crypto crypto = { NULL, };
 	struct drbd_connection *connection;
 	enum drbd_ret_code retcode = NO_ERROR;
@@ -5069,10 +5069,6 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	if (retcode != NO_ERROR)
 		goto unlock_fail_free_connection;
 
-	retcode = alloc_crypto(connection, &crypto, new_net_conf, adm_ctx);
-	if (retcode != NO_ERROR)
-		goto unlock_fail_free_connection;
-
 	((char *)new_net_conf->shared_secret)[SHARED_SECRET_MAX-1] = 0;
 
 	/*
@@ -5092,16 +5088,30 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	rcu_assign_pointer(transport->net_conf, new_net_conf);
 	connection->fencing_policy = new_net_conf->fencing_policy;
 
+	/*
+	 * Transferred ownership: on failure from here on,
+	 * drbd_destroy_connection() frees the net_conf.
+	 */
+	net_conf = new_net_conf;
+	new_net_conf = NULL;
+
+	/*
+	 * Only now: drbd_alloc_digest() logs on the connection, and the
+	 * connection's log prefix needs its net_conf.
+	 */
+	retcode = alloc_crypto(connection, &crypto, net_conf, adm_ctx);
+	if (retcode != NO_ERROR)
+		goto unlock_fail_free_connection;
+
 	connection->cram_hmac_tfm = crypto.cram_hmac_tfm;
 	connection->integrity_tfm = crypto.integrity_tfm;
 	connection->csums_tfm = crypto.csums_tfm;
 	connection->verify_tfm = crypto.verify_tfm;
 
 	/*
-	 * Transferred ownership: on failure from here on, drbd_unregister_connection()
-	 * frees the crypto and drbd_destroy_connection() the net_conf.
+	 * Transferred ownership: on failure from here on,
+	 * drbd_unregister_connection() frees the crypto.
 	 */
-	new_net_conf = NULL;
 	memset(&crypto, 0, sizeof(crypto));
 
 	idr_for_each_entry(&adm_ctx->resource->devices, device, i) {
-- 
2.56.0

