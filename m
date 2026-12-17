Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513218;
	b=UtndqPppxqlOfkfJWlRJ1x/VAIdAe1d44G8+5wCdBl5BTWEYpVe4OUSlLn2VEP3JchQ+
	 km3kt4P3QBXFkgoWQDQug4gFfoceXOIROyRNMDOxtw76Sugj+vAGJF1FSJ7eWUzFghXNH
	 w+8B9sgm3dCbS0OruJlt2djifmVJBRYn3sW0fvKaqKN3yAY8NKHrsa8ClqaCVAGw33H32
	 yHK4famd9hZDDrPtnILM9bqnW0KxLVx/FNbc+e+Y2aUyX4c5yyD+2BpHEonyXv8/LrTJ2
	 z7/7vHFBccgud3LxeLmP2QezsNwJ3Bv2NhFwBFGHhqTgwRjYfEJpbAo5r4ayniAv7FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
	b=i70XI0SjaGcoQzgPEABII2erue8RHxhF2AlPiqZkq8w8m+POKU1Um/OblX6xw4aIW7LC
	 9eqHfeqx6VQa5geYTwxfw7i+3CLijMhd4Odo7ySytwBHZnCTHz6G+6niKB16Rfz6Ey8OL
	 jQY8RVhoDC3zsQaw2comJ4M5NC0D0527PHkt01qDx26eKefcw+Cwg/03chPyY/0zu6u95
	 vFH+m6+fGGT46n9ZlAWXi85HIQFSpZ1i5N9sLD2/9A9f3idPbtGjFjr6GJoASr6qX/LhO
	 0zmXEqSc6HunmXfjOgbYxNt7C/WsENqxHoOxETofn5NXqRkic/QcUiv5kHjzzjsCNkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=na+gpAvV;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4AF606A323
	for <drbd-dev@lists.linux.dev>; Thu, 17 Dec 2026 13:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4AF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=na+gpAvV
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so6254405e9.3
        for <drbd-dev@lists.linux.dev>; Thu, 17 Dec 2026 05:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797513215; x=1798118015; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
        b=na+gpAvV+6NOs8H33m6hoKVVeD4SoJnTMOsc5dNBtMD7NlzzTw0TVwpJEfmur1vzkr
         6Wnyhg/N6S7sfdlp59a9ucRjar1+cgvjKPfofAT+HWultyY5Fm19JbC4+/G8cPTVtyNS
         mS7ut5vEA7tA8EqYrb5XeVi0NNhXKRcUwu73HPa6h8e3Pik0AHlxbz5jPyifVyvtxHlF
         xeah62pRdQeokukJSebNuqRRk0c7ZSBK0pzPQpcroyQKv5+7+bCxT8qhv92PVtDqs5NG
         oGcSCZ0HlZeepo/mNIb9jFU2KOjTJtsOw72V1y6+m873sBDQurzRYfER69WN9oLJDoYO
         9wKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513215; x=1798118015;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
        b=x6ur7QgCibq0w+dN91//yU/xJav8RFttvCs/0VmAS45RJfwHyl6ntte/GNhhSyoAhU
         AMJoNRn6I38TMENIZ8S/o11hO566bTaabjDC7LLySpg6RFTZn0zWWnqjoRyabhLvA0gL
         2+rcJkktTm6m44D6fH1E8fhO56TmkQiJuaKHoQ/3Soo0LWjreXqyEojfU/QEscDJ0hjZ
         Un8MBbiyGCw7fxLZFywclp/atnT9mQr/vWb9fWZoHo4egeU3w9JLDfOY2TZ/tkfA2urK
         tXwLur9YFB4S/gTuCykXUfj1230mWm+bquLySvJ6QkKMwHVVAtXykE1frHZXteAwTlNl
         mD+A==
X-Gm-Message-State: AB4q+uEqoXbg7KJjltdUA1Of+DwMBtumQimqWqPQDMYMRUNP5Y0DvytP
	0eHBtTfjo3lbwdqdT4Ouf5IqSHYHGwxFz4ezog8RpHvVJ8++HRFjc2c9OYI5cWYZQ/s=
X-Gm-Gg: AZFdTZfjYQXJdppQVr45Biwexk2ajBOJdn1/3QFsOvN8kaNshqANgbB4ZggopzMoZ5a
	UvKrY36Lda1ZJLLbAFXsA7TrpdyynxficPxrjgYoNR6ICSXTFsUvU73Q6sJQDYvvYB/OZ5h51KG
	w0xkeVekEEn7w4ysf/fY+jAePLsqszipVbKDRSIIZdyeFn+pclLjtbdR+BJXbEI+AFOTsQSfk3R
	Xsm9xrxNm1SjHCHKxWFwT/jd9GvAfXUZ8/XP4qNIw2NzGUeQwfdTjsI6+6JSyIK7j9aRWl5ZvHw
	nW6pObcoJyqwoyD6kKfhLF729TX3jGIgIShPrp9dx2MOIQzdeDzr6XOj7U25c4vro0qX9S4cc5M
	//zPQNxErtatNXRE0UCOG9t5PFN2XqZb8XAcXyiC56hPfdTheGER3aXuB8rWm0xkQy1ZGZQKxgD
	8YDAN0AyV/Y7X0cDT++i9R4iqY8iHZQT9We1xR1EQdJziElKfRQATWAoQfhZAaW7iSEfEc23RKF
	x9NB6wKC4VUJMQFj9gsWPcrw2iHVqMRMtJuMuR95rrtFw4oP3wE+Ms5hNVUZNMCqB8s0qF4monW
	2f0w2pYw8Mj69baVJqKtsy73x1OlxEdEbS2+dY1yMvuM3uXkTH+Sn1xD0ZyHmv6ub3FExwRceoU
	GF50dxRsZZTqonSLn8g==
X-Received: by 2002:a05:600c:474a:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd9e0ce4a2mr33690755e9.21.1797513214951;
        Thu, 17 Dec 2026 05:13:34 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm174037515e9.7.2026.12.17.05.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:13:34 -0800 (PST)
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
Date: Thu, 17 Dec 2026 14:13:33 +0100
Message-Id: <DNN196H354X1.QDHRCUUFCCFA@linbit.com>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: shut down remaining device timers on teardown
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: <luob87709@gmail.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
X-Mailer: aerc 0.22.0
References: <20261207073845.508-1-luob87709@gmail.com>
In-Reply-To: <20261207073845.508-1-luob87709@gmail.com>

On Mon Dec 7, 2026 at 8:38 AM CET, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>

[...]

> Fixes: b411b3637fa7 ("The DRBD driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/block/drbd/drbd_main.c |  2 ++
>  drivers/block/drbd/drbd_nl.c   | 10 ++++++++++
>  2 files changed, 12 insertions(+)
>
> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index 111111111111..222222222222 100644

What's going on with this patch? Obviously, it doesn't apply.
Please resend a proper patch, thanks.

> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -2163,6 +2163,8 @@ void drbd_destroy_device(struct kref *kref)
> =20
>  	timer_shutdown_sync(&device->request_timer);
>  	timer_shutdown_sync(&device->start_resync_timer);
> +	timer_shutdown_sync(&device->resync_timer);
> +	timer_shutdown_sync(&device->md_sync_timer);
> =20
>  	/* paranoia asserts */
>  	D_ASSERT(device, device->open_cnt =3D=3D 0);
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index 333333333333..444444444444 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4486,6 +4486,16 @@ static enum drbd_ret_code adm_del_minor(struct drb=
d_device *device)
>  		_drbd_request_state(device, NS(conn, C_WF_REPORT_PARAMS),
>  				    CS_VERBOSE + CS_WAIT_COMPLETE);
> =20
> +		/*
> +		 * Stop all device timers before flushing sender_work so a
> +		 * firing timer (notably resync_timer) cannot queue device
> +		 * work onto connection->sender_work after the flush.
> +		 */
> +		timer_shutdown_sync(&device->request_timer);
> +		timer_shutdown_sync(&device->start_resync_timer);
> +		timer_shutdown_sync(&device->resync_timer);
> +		timer_shutdown_sync(&device->md_sync_timer);
> +
>  		/* If the state engine hasn't stopped the sender thread yet, we
>  		 * need to flush the sender work queue before generating the
>  		 * DESTROY events here. */

