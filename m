Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011528;
	b=J3aQ0A7y5iqmWLZnFRM9zQozEVxd4uywftLHUJRSCuoHZxJaIqgvLb+5ht/ukoLrj70l
	 rLV6FPpGRtrNugaKcgvszzuobCyzq020/Aq0vcOCE0zkwpXhZGlb9j8vVpT3K+jwrA317
	 +dFIW0irSkE4CdPw/kAsd6qF6Cww4hlut5hJWGsozZacVG4SMg8viYFb2Eb1rx7ES09f9
	 fAaqWoY5WlqW9aCsHP7dE8o5X0Te2r8LdBbUjTAvRZS4Bo0maACpg/XFr0Gqn+9l5YafN
	 A55ixQqpWmO/1j7g6iuRa8jYEJEJ28CIPlDT43GC/LJV5kTObh6lqG3riYG/6bQffsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
	b=lKZTCkErA5g60xm5vIgVrQUjgx4hkMo+LXHFEWk6xxQ86lJ/WVA0RJmsl9r/nowP5H6f
	 F4vpOY463SVXx188MjvgIV8zJZ1+MfeHxlwovAcBwxukxY6GMFT7nSc1WA0NwhE/K2MFr
	 6KthPj5n3JFL0ACKYnJbWclJhF/gq2aGarL5xfdpi9/teHqNA4mxyFM2AVGctI23BEC/b
	 g4JMuwxBWYi98wKgv3JqxSdSDdO/YP0iIzl4JsW9kWgqTe48PByVYc0CDrYE4y6y9XKV2
	 o2Glaq2r6moXZvVRywUv3WGTJiltHcHSHOqT4zZ4d60IDg4szokyJ6chemjr5uDdZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=vTOTLApa;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A777560A2609
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 17:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A777560A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=vTOTLApa
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso8474635e9.2
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 09:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011526; x=1797616326; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=vTOTLApa34TQZfhgGacs1jV1DMhbIxG8pjN2SSM2CmQAIGEs2bD/glaQomIL50B5Gc
         1ZF9aQLUJlKEoKrPAFLaknVDBPrQp682jHTPYIjrhruMlrJ/+lP5EA6P+oH00zsSSHHN
         yN41ETLTMkdugX1A7SCTtXWaS1dcCsMjk09EjUEHN8MT/qaoB/P/ezfhq6toxFgEUxRz
         x0SobMk7InrIKICDXXd9cVqJQEo1AyXKTUwThsRJUhWm7dJXCi6Lpo/2W5f8LqIzE35h
         3q9jcMOeGEO7MSqlLJYPJO30+XbJC2UjMrJk4HjMeNV0duyVAGAj1P+785VjcsQ44uNF
         7sFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011526; x=1797616326;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=VxUcEJfqF37WEgqRAHkGUpE7I3tHa6kIia967ODlgKnf+2AbYyZh13UQH49YMUaCtw
         EDcq1Ofx1YfWv6wess/nhOJuanhwIf5TmMNl4XEqADYzDKiylegXilQ1vM7pHENRRNWI
         BxImIlYocaE9Q5NtnHTqqVehnAnbfAtxqMHsrXnoE1XSnm9NNItFV+JrQBKh+jDZ3Ikb
         9ZNolyHesQRpvl6+C0KhrlU9JRaixb6YjYBTRZOlDKFwQg1+v9fKvuOko9MrkHOQKOIH
         dxWTZYy3R3YyJMZScYl/EXFUqx/dg1Og3x1N4qj6JoqHpV5spUJx3bWEciNFGXP0mWOV
         qHpA==
X-Gm-Message-State: APuU4Z/HkYgGsfxDj/n1wKxnyprebeh62zWdypDCGwXX6jc+9fyrqRbA
	N9zWNpUs8Vruyw0skCoFrzyyLizFYEUmyDB7PEzNgCsX/AqxueF6XL02WgxedoGQRV4=
X-Gm-Gg: AZFdTZfzJWmZDhARtLns2jiMaooO9zm/MhIP17GNYQsEtVZRzkrq1PnzsEmjiQoHUPC
	wf3gfd0a1lKaHJuJqEKWJdIGTEJV13jYyMByIHw/ON6qTsq0mQPfo3skQwIuPF9Xej/rEVkBuek
	3z+iHDYpLW0y3UROMB7a+01XZJCO/iZo5/yh0fx7S7Yk1W6TX0W8Aiq90Zr2Pnzeeb9hnuM9v1e
	wG7+Baz630WRVRH8JYfF7gg+gBUftJ5IslVLomQ8KJaw1iNnadvzo78F8kW8mfMexZba5610Kik
	yz1hQu/WuGlS8f7ZlSm8TDpkJIunxm1hoaygxEG0ati9k0wVHi52PpPSAQRxXluFK2j7la7xsiQ
	yflXFFA594EDxaeUSIMHL8tT9P1g0//lpdw3bgV02KsiHE+35zNxuipXuxPUwjqFwUBPPlZuH4R
	M3XKwRa8WzoECcspeDgZHzlJeTDPoltOaYPqUGcssOdkEIND4/oU9VCiWvPDEZVIt/QD2fzhmbL
	dLIPyJHVXB11pdlu8km0hDry1zr+obumlb3v25oMLzQgnuv2s/lT93f1dDCrBAH8VRzWayS2z/L
	Q0e+NZF++BuhO/5cbT9LuJbpXK4i1Av4karJype4ktffZrG5qZpycIMQODuc/K8Mc1EkFkIyzQ=
	=
X-Received: by 2002:a05:600c:34c3:b0:4bc:696:ee71 with SMTP id 5b1f17b1804b1-4bc27b82c12mr63695795e9.23.1797011526178;
        Fri, 11 Dec 2026 09:52:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:52:05 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v6 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Fri, 11 Dec 2026 18:51:31 +0100
Message-ID: <20261211175147.688458-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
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

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-7-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

