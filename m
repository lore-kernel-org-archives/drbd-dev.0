Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459807;
	b=tyRL1lacmOiZkxHouzDmlsyA2jvPqpquuSemSlNBRF1bKtCLxZH8pY9wVt4yOKZaY3gS
	 WkHtGkpenjMc927WQE0M18/3F5hfRfWDdIvFMvKfKtUVl8ftBMggNYWZoAsuLfmCdbpOF
	 6yTN3zry9yFq6TzZrruAQ8opmBZtsNrqnOVeyX3WGW6iAX0/HZn4WtPSCr324tIgJTRJh
	 Tbb2Bx28IeS/evK17ZO/7S61b466+0T0dey85gn8S/ycEu5VRB9q+ZJ+Vp9qIX4y8nslc
	 TRrTekEXCxhQOBUGa30SNft2ly3k5xQChnx/o4MZqk4mXK3Fg8PH13JAfj6fc4cJlrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
	b=uGqonWVxRIP+UfiypewhVYZZ611cST76W0tNffS2L5Ib0VZzB8NyP13KyQH3tf3m6e0P
	 I1Wza68MIWEhRCHIhS8QTJ2iKQqAmKwPGc92Ffca3RqTNsKkoIWy6e33A+pNGHvc4jBkD
	 BtinxCS0UoGFXG53vN7kEQ9vYmtknhTc5X6NeqyvEYPfxC+ZHnNPU8AwraJVqZodFZynl
	 BCUBuCa1eQ1kONSztDpGZuDKM/NxYmnWKNfASi0XFLvNX2Ias4yr/oco+MI3uXoVdqSnf
	 ivOtA6SSVDtcP2xR0otu7ZDRx8YGnqdq7noGRSjRno9DRLzwCACgFSdXgC20re2eztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=b7yyGi+8;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC7D606A324
	for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 22:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC7D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=b7yyGi+8
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so32291f8f.1
        for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 14:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797459805; x=1798064605; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
        b=b7yyGi+80/b1gwY0tb7oijADjmP7fV//iEv9O9ytwa1cXj4MXSZf5dydY9lJTSkJnx
         nSZ1wrJbO4F5ZM3IoVsIgdhH4oFL6SEzKoDbqCpIk5Q+dGNMVMtuaPMdr4+toadOiZQw
         b8Rwfp2WCHgFkK8pimvmsmwBHtfWl13hlQwFA6nwgsbx29fFdDTnhrWVFq3LCCkj7YI9
         iXw2szs7y/x4EG+LS67PxCEBjITv54KCeAe/rgVhQGOfThXXNEGdssNUSIIfDXh1oxKU
         EXY9yLLfUnAxTMAQm7vZC8qiNW6E45rNfJTzwRKfOTamc7kSZAUlzWMQg/6PyUgwB7r2
         5TKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459805; x=1798064605;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
        b=RjbGn1MPk2ubIUVHkElrqSFRuvgZM0v1Z/3JSsjm9buOHZ2+yyVkwi/uc47d2+meL1
         brX3iun06aj5Vn/F8/5DGMdrAj7IZ8qN06bTHu1ja464TMBIK/Q08dC4ZpmaEJV+5f+j
         kdKbKts8XftBWeqnZgvaLoRZgygePBZEnWmMGbZ0XpE8pWNRZcWU4YdixhAaGkoZDhWP
         z/v2LvDXnfdwkFaCcd9qWJNBZ3qSxXF99vNsOKzXMlemakAgjSRX11J08SdrSn9V+2sG
         goWHoZSz+BL9nyw2AAyxgMS/BthD0+5bGePJMj3RK8wIYx89oqtrN4DksuAWN1xCSZQM
         jTOw==
X-Gm-Message-State: AB4q+uH8JV86eqaFeubrYq+YfJ9XaHqlLVyMyIXvpl8O085OtdqQFafl
	u3sGkQprqMqFTJnnvyCggt+UzG+BZ/rkcvckBGv4zTdBVKSsmXcrFyo7AZSCsFO/GBo=
X-Gm-Gg: AZFdTZfP28AxTZO7I4ah1yDczNMoS31I3AWZK+E4F+3qLYeRTsIcgZp1pnUW5NzaB9w
	3FixI21MhT2ayfKBzsxp+GtowCQ9ckE+qaQOSg8PvAd87S8slxq/oH/jC12YbDhOKbx6NFL5JAW
	lhR7wEHWU0kBELElCLfxJqjmf0R4O0ZG6XEv+/R2gLcmHoxlXJmG0y0IEKKYjkSNKMnIqkUshlI
	M3u9jpFkbatepfoDseay+sRyk83PvPQ4XxLysE5j9Fy+LusuyIJQKLlj79AtwcEqV7PiSXthd1y
	WPXAvtB0JhZlNX0L/gsnNsmh5QRFqX89tBMOyA/a6jctKxByEON6inGo/1daSvk630XnfjdtT+8
	r6vL0VYSwJxmsO6xvw+pa2df0txyBqj3MMa2d5WsipGf2mYhZwzR6nQbOu8/6ILw9Plb+5F7+Xa
	mzOZHqQxPl9Ax2VrX0KcrYFfY3bHlLaG5XQHyD51cY4/w3zwkO7xI6fVz9OGSTlqVzyaB6HDlqi
	MwHPACDHjALhNXNMCGdfMHZMrpIS2BIzFQtSO9RxXMaMqCtavgs5pRZPzkskFAJlA6vFSQr1Xxv
	cXUPnIM2MEGKy+A86eyrBFBdcr13nMnG95Ux105vlx2bKI4G9OIDrd7BhYwv8HbEdBPW2YUKPod
	UyhYlq489BKrKWq8F9g==
X-Received: by 2002:a05:600d:6510:10b0:4bd:99b2:3629 with SMTP id 5b1f17b1804b1-4bd99b236fcmr15796655e9.20.1797459805279;
        Wed, 16 Dec 2026 14:23:25 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm38596315e9.1.2026.12.16.14.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:23:23 -0800 (PST)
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
Date: Wed, 16 Dec 2026 23:23:22 +0100
Message-Id: <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
To: "Yuyan Dang" <dangyuyan0427@gmail.com>,
 <christoph.boehmwalder@linbit.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <axboe@kernel.dk>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
X-Mailer: aerc 0.22.0
References: <20261216061803.397-1-dangyuyan0427@gmail.com>
In-Reply-To: <20261216061803.397-1-dangyuyan0427@gmail.com>

On Wed Dec 16, 2026 at 7:18 AM CET, Yuyan Dang wrote:
> In drbd_create_device(), create_peer_device() allocates a default
> peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
>
> Tested on linux-next (next-20261211), corresponding to the DRBD 9 rework
> series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
> and multi-peer", Message-ID:
> 20261211175147.688458-16-christoph.boehmwalder@linbit.com).
>
> Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>

Thanks for the patch. This should really have a "Fixes" tag for the
mentioned commit (and also the netlink commit, since it fixes something
there too).

Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and mul=
ti-peer")
Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")

Otherwise, the fix looks correct.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
