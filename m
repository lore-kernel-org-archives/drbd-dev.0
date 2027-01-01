Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832293;
	b=yJwgV5h+wxOhw+1VxCxsZuxdJpAZkny2OFgu+PBMAZPOgCEXp80WJDMW5HsrkFqnhA+w
	 /pzkY6cGMtH7jHGNtmBb67YUgMLenb4JCnVGFyXzphjIcTj4Criv9Ulf5RTHtdjoCdeUC
	 FN4w/bPAXNnmgflDthyxno40THYpdSSJX3R4/ZcFE/0t12IvIZLaVWxmO6MX4m9dIiMH+
	 ZgPeNte9XaFTgXko1Mbz7nSWNnMmCTsUSviy3w0YYGV+eFseCMBf5yh0oeoz4Upn6xtI2
	 YuZUhO+oZZhAOu79OuG+rN1+0SVYhOApjl4y3PunN7cllyufoZMK7A/pZAd2fseUwfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=RAUnksHe+gH7OtgUVUvV1VmUMqgO23FwmE5oEfscrIE=;
	b=hnThXMsvsLbBjerXC+Btn0S4FqTAoPXYo6oOswaMFshePeVXfBPI+OFH65+6yGCpKFwP
	 Aj93FDhlW6/LO5W+WSz6kaaL8f6KfzuAlpG+Bi0IEioQL1ZwXX9s+Ka6c7M6y8eVTHPQC
	 an/AomZx1gC7VssvFl05BCyxDUwOVgEux4+eeIhUbtjOeJS7Ds2hTp2B0vhqprXLHmbKo
	 2r5rw3IXecCBcCK1fJ4me86vAWls7isUkjXp/KRRUA1nx3xyIYnJof2h7MNn6uRSlqdIr
	 zOflUxrcPxtWiJrvbnefMNUi4asWNL2m5eHzzYtv+0GPuBGANuhyzwsSMxki7ADvJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KvscjTrS;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9F7606A688
	for <drbd-dev@lists.linux.dev>; Fri,  1 Jan 2027 19:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9F7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KvscjTrS
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16702431eec.0
        for <drbd-dev@lists.linux.dev>; Fri, 01 Jan 2027 11:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798832291; x=1799437091; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAUnksHe+gH7OtgUVUvV1VmUMqgO23FwmE5oEfscrIE=;
        b=KvscjTrScoN6U3yA1AA0jIfMGy3tFA6VKgifEbYdsNzhTl0Etn+EP8qfCuCBmebqrv
         FSibEFyFUB/lAltycS4aXM6Q2shTxAw7WxSSfe4tP2CGs+VGBExqvBT90G4IqYUWvc5+
         qwNCPIj10mxuK+7oUKPVMeBQ/ZgAiwcDNaYxu3vSlnv8F3003rRSTXyiyMGPL/3hqSMs
         I2LQeJPhPJheajRMQVd2N7eO9r/n6jjGbneqx7vMelYkVuSZWOFqvl8egHJ07KoEi9Bg
         J9OvJnVNfFh6Dl2lfZJDsRHz+Y8UbeYT2ZUurE3JypRnwT4OSCl43FqhUSi0qYn/anbm
         Y8hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832291; x=1799437091;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAUnksHe+gH7OtgUVUvV1VmUMqgO23FwmE5oEfscrIE=;
        b=Fz6p7C8GfC7WTK7HPJnsPQLNXJyh/eJ4vJ/so+t1d2d7A06uMYAh4NRmA8nPF7etlG
         JZkhihziq8VHqxaktni4lzfPDIA1LdI1ekJmfwhARuh1aSC0QQ391LXspC8/8nAOT/AO
         OIHaHZdeJAaj6a97a4JmCpftF8dYbIwDP07AXx5V09HUA64unQjpgKaJEH4deXchdlOu
         Mr7whFKI+qo+HqqPl6CJRAgHTBuBY6s1QdEsbEQeNnM85zMM72Q+Wkkkf6FmP2kriCwW
         LLSctMtCWeY+0SdUbbyBbC9I+7JTCnKi6aT3UYcc6sMq25DHj9DmAWAGmX7qR4eVWrm5
         8Imw==
X-Gm-Message-State: AB4q+uGQqH9t9Mw6UOBZ4ymcTscFcMLt69/2yET3urmhx2COOybCRhBJ
	TiPe4uqlZQV2z8HpUkBRXB+UkmFKk3Pe3NOenai5EDh8BFjXQhwmMp+N5xUeI+9yga6BzbXV+gs
	8DgYLfIs=
X-Gm-Gg: AZFdTZcCLOnhmBTQl5TnWeBl4EhXElEv+kyw8PTb1I0mCcyOH3nLbdklHKAmnkQZUCK
	VsWEdVeH0l6dWB9QujzFirLQ6wb+ZJlgiO/l9AyYbMeBWWHq2o31Un36mrIs1RX3RxC2mAeTSxC
	5WBwH7x5cBw0Q1taqT+87J5gtU/AB69XjhjhDHqDULu5QEd+0tAemuUYWTFmxagBwG31Ff8vgV8
	emwPjXZyg+nNAKEuzfhbG9EAMhr7CkbJ5HE7YfjkiPnadC/dwRCFLKuwZZFH0EkHzA5BuQ0xt0i
	IhcQ+0VRJn4AW5Nrw+iMfUqSYvHqjassCsf37zIfAiv+I4LnCvlkBT/ZnJs10OSdy2Kcyx7iprK
	tXUfukIrFPGWw8Mrn+cr0zgldrH2v4VCe6ll7ytAlO8ci2ZKMjW+2dpIfvP8UNi7wJsPZz03ad4
	QYztyrggnd3tv8TKrsh/xlusjGDttsYtU0riTBzR3gZ1jXbmrGBhI8yHoCLwFWx2WeVxj4cYWGX
	2ooS9Jv+zqAxXPw70HAxFb4UDkghkAsitkeYBX/HXCK1UBOY70i9Jenz2Ke2Yj2xZbPPAiOafbU
	CPuRne4jJCyD1RmUMkzyiykAZZMKz573RB3EqxL9Mpv8oR8KwDxphPGwKttAl+Yq93tXDd1XRtP
	+oaEU/VB1IFUPcHX2Hit5EfB4zWYtdE6vfTciDNYh+DIy3YtQMMnVtSKH8TWTnpwMOFCSN2PJ
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr50010191eec.15.1798832291413;
        Fri, 01 Jan 2027 11:38:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm102504042eec.1.2027.01.01.11.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:38:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Sasha Levin <sashal@kernel.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
In-Reply-To: <20261219235042.3708186-1-sashal@kernel.org>
References: <20261219235042.3708186-1-sashal@kernel.org>
Subject: Re: [PATCH] drbd: do not sleep under RCU or touch a detached disk
 after fencing
Message-Id: <179883229049.22824.15904104621147978949.b4-ty@b4>
Date: Fri, 01 Jan 2027 12:38:10 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 19 Dec 2026 18:50:42 -0500, Sasha Levin wrote:
> When the fence-peer handler outdates the peer while I/O is frozen,
> w_after_conn_state_ch() creates a new current UUID for each volume marked
> NEW_CUR_UUID inside rcu_read_lock(). drbd_uuid_new_current() writes the
> metadata synchronously in drbd_md_sync(), so the worker can sleep in an
> RCU read-side critical section during a fenced failover:
> 
>   BUG: sleeping function called from invalid context at drivers/block/drbd/drbd_actlog.c:88
>   RCU nest depth: 1, expected: 0
>    #0: (rcu_read_lock){....}-{1:3}, at: w_after_conn_state_ch+0x275/0x520
>    drbd_md_get_buffer+0x40/0x310
>    drbd_md_sync+0xa4/0x1b0
>    w_after_conn_state_ch+0x370/0x520
>    drbd_worker+0x6a1/0x1380
> 
> [...]

Applied to block-7.5, thanks!

[1/1] drbd: do not sleep under RCU or touch a detached disk after fencing
      commit: 062843af5ed098ee4487524c0646c9d0257354f6

Best regards,
-- 
Jens Axboe



