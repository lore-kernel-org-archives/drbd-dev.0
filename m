Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915234;
	b=pWSvbr5kmJdUzNqdtXJ4SLImclsWIF5dEu6zsrooyNrZVlPhPX9Dn0NToKKQEj6casd+
	 HWMtO2h8XeilYdvxU36cmS9lrCzmZU+V2dpi6Mn1RAtHqx6N9MOc+6k7vhf0n04hD7zLc
	 j1KwccOMEFuC6LN2lbspgsp11SLz+5j37oSVE7DtDo1h2mWYMm7P+0ADx3HThdv5VNl8M
	 nY2huCl5o+1QcXjZh8wEUo2X8RTpJsR+T7TUJp9anSXbbK8nMVl+GZR2DEbHzddaXCPZb
	 Pa+Fu1H3XypGD8VkxkOD0rPn+EJezdNvtiFFp4muJ0Agvh5WtSNDN+BHJ7b20XxHSCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
	b=RFfpjn8zDjXQRjWueQqO8rQF2V8HUPvb7JD44wQnrYGgg7+VymauegGbv6hlpjtxVK2n
	 7HkjSXmmiDQULyhEwuL1oHelDj9g+8pc+Vkvi5aA1FKAQhf/HK4cWHvqj3Wf4qcLBEoQH
	 cQxDkvoOULyImFaxG52eNGLJ+SG+qGySj8P6YlcfqHPzgwrv19zFXFqfS7hIpB1n/+i3m
	 eUjbqe1v+nkDIgniVZ3S7KPBFqKSrVmg8HnVbz4Yaf6Qvk3Q3t3JbxQqfaYaTmwFnr1A6
	 6pEk/2HA2e23BjRTglATvC4rUx9l1sr4vvGTxNUxTAaXEq6y8licmOhyCiFJMFEdW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=mUYt4VgZ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4672606A325
	for <drbd-dev@lists.linux.dev>; Thu, 10 Dec 2026 15:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4672606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=mUYt4VgZ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc20334795so7260655e9.3
        for <drbd-dev@lists.linux.dev>; Thu, 10 Dec 2026 07:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796915232; x=1797520032; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
        b=mUYt4VgZ1Gsz+U4RTFreWNjh3+5h+3A5l+dxPXn6Nj9ZzCpAxLRibiRVdI/gWWa7Jv
         37MlF0f+pnV0YdNOsPQwgKGeYtADNMWidsNXBZw/HwInz+Ux0Bm1c+SPTW9J/22hC5Xh
         bpqu7XTCpx8YdQiFpfCMGzlceLGxZwijJkPSCg6HZvfjWUHrhnwOoRQ5i/dwXRjFr5Rv
         ikMXTniciiD3A2pqj7UN1kKbxmKDOAn9z5X/6bhR7Zn+FuFD7coLx6kzEaRYbMI89vV2
         lfsJ4K73nasO+ML735erSwn4S6lXDdFlgau5HbEEyt4/TBw8J80I1uNQ7CPfL8wmJZmn
         eDJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915232; x=1797520032;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
        b=aXrq+TjLY7kCN3KVG0HPKNWkjP6i3olmPKVgG34Jl+KyjpMuZ4Pc6OQv6ZEW9IaOcr
         ddt8rq4a5X+iq2kTBpzyk48IuyOPZQ+R7xiUVXURhk/COARkR6Gp10LfsD8G3Lhlglzl
         wJZV9Td2OntINKxUD6tXFYToN7GjRdElEytP0ivLRe0eXA8fMpkoNLO5VKJHJ/iWnB/s
         mPkpjZ7ls+ZrBiRUclar+c0PJL5dkgdEK1HFrBtGj/++XocH5lgpJC6tfi5iaMetnPMl
         IwOYfO0xNMPaod2P2/FmWsq1EtBgKPkJIJ3pbCjnooWUp24m062Tcj9cKpaAxTysBWS0
         c9KQ==
X-Forwarded-Encrypted: i=1; AL+hErFJSPdtRqBfWXbO1qQdIizJiO25b0ArZnRbSWgeVnB68jPwUUCDSnmjQE35LHeDoJk4YJ7hYo6oMw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG64FNsJBY8HhHrP7AaLVJFGTKty/pbJMqxZf66mgPSyM7P4YLa
	ZKn+pc6XjPNmAzZjmqNmBp9ZX+AbniWp/utFUsGPpqTImrK1uVOqDJw35f/m4pTXgH0=
X-Gm-Gg: AZFdTZcItW47/4v9HxwV3K1BLyXNmwGqBrI8jTqWCAwkYm2g5/1JWZhE9SCZ4IahFco
	WH2KvQiIjeu0vqD9zL0RR3AjUbU+FpWHfS2835x52UpASCEsCxQ9nnx6r2CnZY6+q3ZIKxIKZB1
	SF4+qgXL43Ekeb4p5aPOuDl6/mIHuo/Iyj8p4qOIhnpqIqg7uEEbaDrTMvMMPRuQg/2+Qj6u5Bm
	mgcYLzy4F9TEFSPCAZ4LZqcaYgIt9ZNJJHAWqIsmi12WAdvyrBrlcQkA3YkDBPJDGKpcIiH/R/z
	DWvItyevy8qDul4YDXcghrYDmqUiFb3PKHPqlQw9QQQJ1PVDYRBDcFFhM+5Fo9GVeublR5zTTYG
	E4Eii4+XhJT6iU0wOLAmw9psWp3E63ib0XJoWq6SV47oMFQeg7uhNrHLccvtVOLLM/b4NGDzhB6
	q3fMv0bbby1MnA25ubKxwKodzgN/c+0LJ6JhLmSlTUH4eY3RIpXx+IGZFxL/xi1x7wB1dHRrKmV
	fc6X2zbRNdacoRcilgjqj6bIvbQ1+tW2ydCftSNSaC4g/cNHgU8mr5rvvzkKfmabgUhEm19DMi5
	GVCG0kIcyQUMDa8Dj8gOSA4Xt9g6vkvuYcw+uP1D7X01x36cAwJqRMwo4IXwd0va4Mme5hRh
X-Received: by 2002:a5d:5d10:0:b0:4d3:7dc9:c2f with SMTP id ffacd0b85a97d-4e04c3f587fmr10394801f8f.42.1796915226497;
        Thu, 10 Dec 2026 07:07:06 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b27704a2sm2233440f8f.47.2026.12.10.07.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:07:05 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:07:04 +0100
Message-Id: <DNH5AA7PV7KN.2SMIU4H9UJ314@linbit.com>
Cc: <stable@vger.kernel.org>
Subject: Re: [PATCH v2] drbd: reject an out-of-range offset when decoding a
 compressed bitmap
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>, <drbd-dev@lists.linux.dev>,
 <linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261006141509.521128-1-yhlee@isslab.korea.ac.kr>
In-Reply-To: <20261006141509.521128-1-yhlee@isslab.korea.ac.kr>

On Tue Oct 6, 2026 at 4:15 PM CEST, Yehyeong Lee wrote:
> recv_bm_rle_bits() decodes a run-length-encoded bitmap from the peer and
> accumulates the bit position s across the runs.  The bound was only
> applied where bits are actually set: a clear run advanced s with no check
> at all, so a peer could leave c->bit_offset past the end of the bitmap
> once the bitstream ran out mid-sequence.  receive_bitmap() then carries
> that offset into the next packet, where the plain-bitmap path computes
> c->bm_words - c->word_offset, underflows it, and hands the result to
> drbd_bm_merge_lel(), which only WARN_ON()s an out-of-range word offset
> before reaching bm_word_to_page_idx() and its BUG_ON().
>
> Check each run against the remaining bitmap before advancing s.  A single
> VLI code decodes to a run length of up to about 2^56, so checking after
> the loop would leave s free to move far out of range (and in principle to
> wrap) in the middle of the sequence; bounding every run instead keeps
> s <=3D c->bm_bits as an invariant, which also means c->bm_bits - s cannot
> underflow.  The set-run bound becomes redundant once that holds --
> e >=3D c->bm_bits is exactly rl > c->bm_bits - s -- so drop it rather tha=
n
> leave a check that can no longer fire.
>
> Fixes: b411b3637fa7 ("The DRBD driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Philipp Reisner <philipp.reisner@linbit.com>
> Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

Looks good.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
