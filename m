Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655876;
	b=EEkOk6bxJuKtrdxPWDepVAKf/alRCHRaS/DEiaSEAxJO3KjvBqo0G9fPLGwCjs8v9cmv
	 E/RkhQy4ENtPGZQVyTOg4gQhUbHczcrOwRdTRNY3pO9xJajJztqx4vLlF6zH28m8iY81K
	 KgPSUT54+IJh5UOct1XbQwZrKmkxR+c4nMXLiWmg5YxI8rZ2CbROQuwwohu+B/XaQV+yO
	 Se7IZk0OqWttox2dgoQJy8BuuUAYt/ELR/gRq+Dxtr/761WHiAJ5eefZu4bWu5SM0Th/o
	 4PN1vsFTIzd2bximPC/FDDa8IwbvGXC+dCcgickL7JqBNFJEKu28JRd9AkSS9jY36Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pgbHswvxlR7rJjgw7EyeL4HMtT5igUSEZ3g7g+zE9bg=;
	b=fnh+clcqiOeeC4ffgEpK5AzD4A5mEh7h1hu3Ur0w7fCp6LIovQX2cuu2wral5ffDUXYp
	 t6ckTerbG+mLH00G5IL2uOwLgLRjvi8PrmYy0RcpblLZ3aM0GOGufQQ9vrFpkUWNeV+P/
	 dZyfbP54xBqIhOQTVnb7VZinJcAhBVlIj3hYzg9D1Gm3BK2VWpZ0RxfrkIGrDdHiNYg6/
	 8ssszx7ShpWiTvEvhGfXDsJFkElMDYOXj1yxvjH7JpwqqTy2tCMZExcnikY+2nDh2twtg
	 yNCs70JnkIaXXqyGuwhF0hRg+8+fUOO72ANTmcjAKsY5fL9+Ij9lKjCiYQ3Cc0iRubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kWfgLSR9;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6805E606A68A
	for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 18:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6805E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kWfgLSR9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d03109f4cso3805572eec.0
        for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 10:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798655875; x=1799260675; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgbHswvxlR7rJjgw7EyeL4HMtT5igUSEZ3g7g+zE9bg=;
        b=kWfgLSR98i9AmRtNkTeBwmj638hpjVr0keMtJomFyh2w41Qrp07S5b4bDjOBIjVlBx
         JW7tIVxhrAIGrhA3Vxu/k36/TAvnCjdxcWwcxinvL7oBorKdVe39z0JtcVWppDx1p0OU
         38ughh1MHwj6CPGtvCffZjG38YpsgXTQwisaQfgVjOb+CUbwZmGmCy0URVa0IRw8WPFd
         0pNNuo6gedOOyO1oKd2sZXx2Q+aMSU2qP0IIj5YQunL8gwHrr0IpW8EOwCXFpq2mHTmx
         Gl2nGikAbFG76zTSl4xFnS5tqvwV/1i/PAPOp+z6eag2a2YmBzT1zIQ0tvbHm4JseB1j
         JeVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655875; x=1799260675;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgbHswvxlR7rJjgw7EyeL4HMtT5igUSEZ3g7g+zE9bg=;
        b=WzJSOIpdxCObyfDPjmFznCtAs9ahFLZOX1MjwRK9b8M3lfv25AXFxprwLJcv/hboql
         AHKd4zx2i1QLQHA+vY1vqAUiHLoxVkqIbGcsQ3W1oZ/9/NUA/Sy3ffRbwe+d+gPS1wMs
         8ArM4iovFItC/auE8Y8w7fQktJIEsC0dL0wNUp9lhhA4Fp5GZEGmGdKQ8Cv0eOqM6Hha
         w0Epm2voJ9MlBt4fbPM3mURKbnfKUPTdiF9kqGeMrU9MNY9gFmdu2MyExVGJG6V19jVD
         1x88jsgP0SBzYFAC/oC0cTlBWHr4iHe4i2QKFbuncTs4BlxIGh3uXX4pl/7v/SwKlfb0
         acYQ==
X-Gm-Message-State: AB4q+uG+7nBaB0Z2zwE5WGoN5almJrvHqvpNwT3DWsBtOU8+Bjmsuofq
	hHKr/7PSSnEQ6uzadxLb+Re8z9CbNFYnMcgtNeeN5aH4zwCffCAeyss3k4lB3kX8iZw=
X-Gm-Gg: AZFdTZdBTbQh3y/5JZs4ChRCxgDRrWR+rCrfVT2MuDEdhdgZttTk6w9Z/QLpWprcUje
	APM1VBywfoEJSrJhnMts/EkZjdaL8ryHeuD/C50+busTyffXWkpqdzAusS7GcbH44ajEF0CcND3
	8naMJ8DvGkV4c2L5hAs3J7wftwFbmukL2jqg6/ZQDQARG0Y7DzvgsPGKZF2OJ9huvIrseXWTH6Z
	TTrHHF/NELqF/tBzw++GH69kUA05E2MkBVuztkizb7kdLb7mm7bBOcMGtD3vNbxKaTLXL1vHWWS
	w4LPBRHNq2CA/YnUWCgeaFREoNwUA95DQl1tyPhAmSnDgHMYcEQi/QZh2Ys9OSx15T5nYuD+2Cj
	KrpG/crsTmcgf42++oVMmo6c5s4pOYwu2sTd1DKJMPw+LGyb1sOQfieHrQ9GRHQYV9xO+Dyy8ap
	Ejt+lEd3YGBI74rqp8ToRCudgOiuHBPc8Iq//KGzWdlsgcPdPyHQHtzam+oSRUDvqzn3NNurN+p
	AHr+c+kaQj92kuOc7z9EON827AiZYzbbc8i5waTB1D4MG9kL3LgzquSEVzcOX9QM1q4rOVHR6pR
	dsZJOtpPhWOgSIwvj8podCnKQHk3ANphanWrGjwMeY8wEhJzngDHqPlAKUceNtycptxj8pMrgsT
	bP6e4osQIJUXEpUyXTOUKyb6a0srfzUcEyL+6Pd67zPENPa2qzmxRTTnzagbcZm0N8jB0g0d0
X-Received: by 2002:a05:693c:a8d2:10b0:38d:5c0:9b1b with SMTP id 5a478bee46e88-38d05c09cefmr25888488eec.29.1798655875575;
        Wed, 30 Dec 2026 10:37:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm72848455eec.11.2026.12.30.10.37.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 10:37:54 -0800 (PST)
Message-ID: <e05315f1-aaa5-482b-9c88-0ee65d1b3322@kernel.dk>
Date: Wed, 30 Dec 2026 11:37:54 -0700
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drbd: fix net_conf TOCTOU and use-after-free in
 maybe_pull_ahead()
From: Jens Axboe <axboe@kernel.dk>
To: philipp.reisner@linbit.com, lars.ellenberg@linbit.com,
 christoph.boehmwalder@linbit.com, Syh-Xiong <1850029304@qq.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
References: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
 <179865577044.86970.14346393229418084473.b4-ty@b4>
Content-Language: en-US
In-Reply-To: <179865577044.86970.14346393229418084473.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 11:36 AM, Jens Axboe wrote:
> 
> On Tue, 22 Dec 2026 10:57:06 +0800, Syh-Xiong wrote:
>> maybe_pull_ahead() obtains connection->net_conf via rcu_dereference(),
>> reads on_congestion, then drops the RCU read lock before continuing.
>> The remaining net_conf fields, cong_fill and cong_extents, are
>> dereferenced later, after get_ldev_if_state(), while nc is no longer
>> protected by RCU.
>>
>> Configuration updates (drbd_nl_chg_net_opts_doit(),
>> drbd_nl_connect_doit(), receive_protocol(), receive_SyncParam() and
>> w_after_conn_state_ch()) replace connection->net_conf with
>> rcu_assign_pointer() and free the old object after the RCU grace period
>> (kvfree_rcu_mightsleep() or synchronize_rcu() + kfree()).  Once
>> maybe_pull_ahead() calls rcu_read_unlock(), that grace period can
>> complete and the old net_conf may be reclaimed before it is used again,
>> resulting in a slab-use-after-free.  Even without reclamation, the
>> congestion decision can mix fields from different net_conf versions.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/1] drbd: fix net_conf TOCTOU and use-after-free in maybe_pull_ahead()
>       commit: aa718d5391cb382c59f97da82431cc6e5661ad58

Oops, wrong message-id - this patch has NOT been applied, JFYI.

-- 
Jens Axboe

