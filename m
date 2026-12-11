Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006803;
	b=uqCYXZfcMw8YOMyX/S3kf5LemhGAzH2WHV5jsUoi/fFOd44Q6qok3CN48xm+CWeEjqf4
	 jRhhm7hrf9T2jc6LI32S2DvX+4DEimo+ni4A4c8+IfpWfkfR574bNvKQOuxTrMF9DB++b
	 0/G29EBy+GoEozVvkUZ1LITIRmn5nHoLhVpJYBMKa6/GO2rNezHS0IwCz8jDlF1m5Xr5w
	 3Q4BzQsDelbxrCHE+ClrM4kZt9L0UDuMkb1tPZ2WzO9gj2ZwXvgcKUun6re0CiwuZtL+i
	 UL0AADLD60HmwxLyHtiPntoNgRc8rxpnheRcA1tqqL+Q9ljk27JsrVsHSyykBZiAnXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
	b=2vrpoIiq6wFUu8/fdpHwPbJ3afBdqqmjGQJs/saNnsuN+Rks7iVsr1MmHe+K05zy354h
	 P6x4WGcHEDJQ68C2FKB9m/yDKvR1ouho4C49V/n2ajUhNWYGOyT7UPCrgKc5/jl+bq7JY
	 MsdvpBtlLFjHoYWL1BYg2SO7dzsw/c4bpOiAD69C9SiF8yX88Bc7QYgxmrcKucUkEntUl
	 rUY2xQXHrPZNTku1hUNIaP8AgQ1pJltVZh2DioyLklQDPDiqkxzHYEJ2jVdPFfwF1Kv62
	 6z8wPHnXdddT87v3uhy5YpZOFlNTCz7oIjdGzAz+8EkYujPPJjM1pgBta7OThIVG5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="F/BSnfpS";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC53606A327
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 16:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC53606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=F/BSnfpS
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0918f9e6cso5420175ad.1
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 08:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006802; x=1797611602; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
        b=F/BSnfpS0IwD/5IddnowyhEMfiSn8s2LOU1W9Qf2nSbyN5c4/gjNTg+X4AUyWiBsgR
         LPz0/IxhiSunS0IQrHOq95ykZc+BOnyJBEI+CzzUG7pdz2D0XXH8TzZTwH4bpg+FCevV
         IMntJeg9iDRw5fx1ux/42afElIblOcNcXlBlC/Ij8QXT2EwAxKriWcq4+LV8cLdI8vFi
         5Sa5sgnPB3By7yEyXmzrAKEvzD1Y8m60K3lK6P0lNTrz0ZCBQQGfR2hiiyVCRyaGPhPC
         x2vidrTfF6Zgk0r+Hg0BkEvj72RFFivYmjLciAhQf0bdTrQkjnQkTHOSCuzYPHNtOTwO
         2O+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006802; x=1797611602;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
        b=vrW8GJDmJhfKh5/36pFYTsH3VS++m8NF66JmXkyxsCQ51G8Q+p09ILQk1hasBeElII
         yR6pZghnUMZzhVo7yPxTTYlC5OSaA4LLcHX4/1B7E0c6z0vSLLN3Uh3/2wb6b+H8TyqH
         +gYWq7+J8LX837uPuogZzuuxJmqAigyGfohyqqgP45Bsr40NXYLUpNHCPio3WOfPxm61
         0hO9K6L8r6jPGdrinS8jplnTSjUE2IuiNAEsq6LWcqxFS4yW6XB9moFjiyRfo+6k1B8s
         GpudNbHh/05gueL669PjIpm4nGiI+k+RyDWMK0WZ2waYjeuhlhs6j5z8vEWwjHqmMrq0
         lCfQ==
X-Gm-Message-State: AB4q+uFnzQ/U25Hi5TyTjEEB83bPGK88W4bMXDwhN4KZxaCeXP5oawGi
	FLbhN1RKzZXEHyMZ//QHhIBSDpegN3sMKlpHDULXQKekY6frspjDxHLiFDOl+bDiMms=
X-Gm-Gg: AZFdTZcLeJJHgcOBjWUf4kyCsGW9THA6Y4bfIUqL4PbY0XSAiGazG8j61SBKdm9ANZx
	C/mS5zTQidJy4/k9ry7Jq3zNXhrUxC24f1iwln8uL/aH+cf/HHACfEGkWDNw5qwt0NnWNdNAcBK
	2NkPADSX3bpPvvOSaKNcFRtEpIq16RnJNegwG4vV9IrOjf2M8LAsVeSQ751BbaUD8k5KRNsGsYi
	Sbyar2WvBUz13CzGWCReveW3g14m1C47x2n2aEFUTNaoo4pCNKjaJGKM4ZCpOnoyW0cxaft9kdc
	A/SHMK0W3oDZIS2EALnhKV78APjNpR2Ug6FxirFOpC6bZ8bP3MRnuSfgWrNVjSQFFjNdy40V5IN
	biPj9oMop4NWD6rp2WjeKOkVhrEoBi61j8uHBZDhMEaJMswXsptUKjg7w2jM9rMJluiXTZfer3j
	V9cNlheSt4CctRLotNHkotLSR6qrmZCO/UQ9SC922zy+MfTNG6vLRRF32I54VFeCi7B8zwf85di
	rgE6qPDZCTNM4Tt65Iaghv6XU052PMxH4DObqGiWoh2Nq75QBhQ9aayHRZ8WFcpxEBTs0tNdhGT
	/cuJOH59bCS0pA+gQTMV9DSpx63hgH/9IGBDthj/bqdOdqdAmngtLAXUCfbDouzwkHY8wB1rQnz
	lyqbhQy37MMMNX89q28cysJDSvr6R04ffAcliku1eP1XKvIjmqA==
X-Received: by 2002:a17:902:f642:b0:2ef:e0a1:1015 with SMTP id d9443c01a7336-2f47b8fad23mr29654995ad.27.1797006802006;
        Fri, 11 Dec 2026 08:33:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm21905405ad.54.2026.12.11.08.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:33:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh, 
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Subject: Re: [PATCH 0/5] DRBD fixes for 7.5
Message-Id: <179700680085.189222.14980572971283168980.b4-ty@b4>
Date: Fri, 11 Dec 2026 09:33:20 -0700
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
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 15:46:50 +0100, Christoph Böhmwalder wrote:
> here are some old DRBD fixes from the list that were never reviewed
> and/or applied, collected into a single series.
> They fix the in-tree (8.4) driver and are based on for-7.5/block.
> 
> These will conflict with the DRBD 9 series currently in for-next.
> In each case the resolution is to take the for-next version.
> The next revision of the DRBD 9 series will be based on a tree
> that contains these patches, so the conflicts will go away then.
> 
> [...]

Applied, thanks!

[1/5] drbd: keep discarded packet size unsigned
      commit: 1346a42179b6a5528a42d34ca2c349d17a62b551
[2/5] drbd: reject an out-of-range offset when decoding a compressed bitmap
      commit: 7bed91d545126720275f931e53f120bafb9a3ac3
[3/5] drbd: shut down remaining device timers on teardown
      commit: 35e2aa7cb7d12a2c9db96c6366d980382eb50d81
[4/5] drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure
      commit: d15d537e88fd5d6e1fda9d5c3acc9174c12480d9
[5/5] drbd: reject out-of-range sizes when draining data
      commit: ac7f407c599c188600caccd98ea2c22233bfd7b0

Best regards,
-- 
Jens Axboe



