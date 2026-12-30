Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648313;
	b=cOh/SxSGrPpvHM8bRz3bbrQwR+WEA+Dr43jL8XvW0SfY9D+2yqTFgLj4UNMuLubEtikY
	 9l2U/ZcRW+quE7LvEiFqCQJiom1H0PN/e11wq0/80LgBo9QPgfg6DaDl42KhsXJs26fzW
	 xhegVuwf5gkjoYLfdnfZHbWKwfmI3XBUs7OlAoR7ykQ1PBrq7CYBBDDZEfkdFgN6AKfTi
	 pD6zs1ijO1z/qtBeI7PzQlwiZCcKfo2IB1V8w1EAs7NMmLoWJHVcHxCDREtiPsmX5dVKS
	 Vm8TnHZ2SRzW7iw26WgePap/ce/bt2ClgK1/iWpHnyMGINEOpLfEhKmqhlsPVPoBuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=SBHrvQ70ZYYAWnwxLSAdqRh++vXSASyDiYfhSp0zzjg=;
	b=GJ/9w+s43AwdGeW4eJio7/xriSrqU4kfaTJrUIh+zXmpktSoPiq/wYyr69bRP3ZrPxWw
	 WSniRG3hu6NyK5R1uBl6Q5EMZMB8qxEWlDRuQv68tLnt8h/W2a955//V95teKq5zLr8HS
	 jjiPLVZtpNrhqkPU+3KLqGw2h8OIEDbJoC+FtffOdhIUdyzlEZFXiT2wwi11AaL959tIr
	 8I16jsKuKqLilW+w3Bk/KL4MWz7VpYuDuvDdn5QoJAkd9oeDBEnbrFetEQDbBKG2uju2E
	 5X1qmx63MbeMNqyaObpAm0NRcW/3MzpiWDsDAZ5XHYo1quhI2rO3bl2Ju6ZRbC9iq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Y1JnnE7L;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD937606A683
	for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 16:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD937606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Y1JnnE7L
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso57004415e9.1
        for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 08:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798648311; x=1799253111; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SBHrvQ70ZYYAWnwxLSAdqRh++vXSASyDiYfhSp0zzjg=;
        b=Y1JnnE7Lkf/siREhF2WyAlFWUvsqw1Moi0nVX+w/0f6I8ANF1NrzNiYr7ZTgjcDRYB
         DaSewXGswn1DB2S2jjg9+s4GbtzmlTblrcG//AWOuqCr5CMuPBNqhMAZKCrLFmF2ymOd
         uKcIC3qzpGNlfHOLqqw9htBocTVq9RJyUVpr5bkn5NX4OJl2DPSA4ruKWWjHamgo+Irt
         f6/aWTo1YRWgZBPxlaO9WeALr05WKImb8Ciuzs4bl2yFJYw+8km2rPFjfzj3c3dPQaXq
         gK7O7RF3CuG359N/u+eiqR+GFXSYcOPXG+jOdCUCadA7JI9qD4Epv9KCfJGnBc58PNya
         5HrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648311; x=1799253111;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBHrvQ70ZYYAWnwxLSAdqRh++vXSASyDiYfhSp0zzjg=;
        b=QFy3bUc6JPmRb4zeCtq8HQ/Z+y1ijXh45R1FYAZvCalyR24RR3phpuRgjwNQQWCZJy
         On5YVLAIXynexyqEkY7gs/G6eZ39GN4Hk6q7mjJPYqFyDkQA9m3cgZw3BQRYcSNI1U1x
         BNPnC2tx248kTqi4Odb9RcNRhpYNxkMIXviJ4toYKObEXIXkiQ4MkPSYw4BQdmnxCgvj
         N8G0+4JB1dLkjzoJVMMNtVEB2qw5f4AQrpScsey24BGjP2ZVEXVDg7armck/pap6qfFd
         Vjlb0uDsVUPDGeqkwhyE1iJNkb9+4KGG0hzwO4n1myUHjC79i4UgfErA4bSbPbWZckyD
         GAcQ==
X-Gm-Message-State: AB4q+uFgRrhoqexwAhr6l/FCw6WqVhJzAoSGEjxadn025UKERU+y5GPk
	QvjqQ05OdiksaHRu3KTZpRZtcZ3WwJoF/+k5PYi/fR7i1RxqaKEN6KAKeERrNHRTBGB8c1VxJuO
	2VVz2H+E=
X-Gm-Gg: AZFdTZcGiWJuNjE5/BpwliXTBzR2br8po0HVGSys+gVnlVfTolFPNRfOs1R6Te/vgcS
	30DYe/FFGMKkI3EtbbD2JfwPl14sSBxz77LptEGgv+tkoxNUBk2i/ppvIOLp1QVNeuEgzS9ipHu
	ACsvGYQVW0LoH25jkoNHCQj0EduRlhS589mYlRbJZpaoGnahEPq0p5GmElat2BLJT4Xz03Fctck
	qgiTyn76GxvKFCJAmmAqwk6vCK9HEJuTsdStlxvVe5mlIn32ITsyfI/gwbFXPt2Y++RD/u7rk3G
	8zbHloaxb6rxceljN/rAyiOwYFM4EyXkkG8cs9PNWj4836WqJSCQ7rchl9gjELo01lI639sntDP
	dPkVZ276qUAWvgfKZZbmnkK55pZxxeTUhGlPPTgLohyY401UleDbe9id1iEQYzRQxcw9AXpSqs+
	vEvTFiRDCOWq+9TbgNRm3WnnRiUehjnA3pM4zHR6fLBMuD93HHb05KugXC5zjT+AclWQSeXZX2v
	o8hwG/fZWNZIgBWfDSBw3n7A0bGvM26BnuLBbt5MiULROkRILUrvZAYYxlZFh2gkDEDL7ZTxZYP
	ecVdic9USbNzC4vsMjSqZimERyfjqzffVsri232mBD3n0GzBUhR46J4/OT1CKdSLgG4CS/fUT/+
	SrtKCK+IrTX5XzAGoEA==
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr450155475e9.12.1798648311040;
        Wed, 30 Dec 2026 08:31:51 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm41207956f8f.3.2026.12.30.08.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:50 -0800 (PST)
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
Date: Wed, 30 Dec 2026 17:31:49 +0100
Message-Id: <DNY7M2FXKAER.3I5Y2JZBNVFC9@linbit.com>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>
Subject: Re: [PATCH] drbd: do not sleep under RCU or touch a detached disk
 after fencing
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Sasha Levin" <sashal@kernel.org>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>
X-Mailer: aerc 0.22.0
References: <20261219235042.3708186-1-sashal@kernel.org>
In-Reply-To: <20261219235042.3708186-1-sashal@kernel.org>

On Sun Dec 20, 2026 at 12:50 AM CET, Sasha Levin wrote:
> When the fence-peer handler outdates the peer while I/O is frozen,
> w_after_conn_state_ch() creates a new current UUID for each volume marked
> NEW_CUR_UUID inside rcu_read_lock(). drbd_uuid_new_current() writes the
> metadata synchronously in drbd_md_sync(), so the worker can sleep in an
> RCU read-side critical section during a fenced failover:
>
>   BUG: sleeping function called from invalid context at drivers/block/drb=
d/drbd_actlog.c:88
>   RCU nest depth: 1, expected: 0
>    #0: (rcu_read_lock){....}-{1:3}, at: w_after_conn_state_ch+0x275/0x520
>    drbd_md_get_buffer+0x40/0x310
>    drbd_md_sync+0xa4/0x1b0
>    w_after_conn_state_ch+0x370/0x520
>    drbd_worker+0x6a1/0x1380
>
> followed by the "Voluntary context switch within RCU read-side critical
> section!" warning. The loop also holds no local disk reference, so a disk
> detached while the handler runs can make drbd_uuid_new_current()
> dereference a NULL device->ldev, killing the worker with I/O frozen.
>
> Drop the RCU lock around the call while holding a device reference, as
> conn_md_sync() does, and take a local disk reference, accepting a disk
> that attach has already installed. If there is no disk, change the
> exposed data UUID instead, as resume-io does for a Diskless device, so
> that a later connect or attach refuses the old data generation.
>
> Found with slockdep.
>
> Fixes: 43a5182cccae ("drbd: Delayed creation of current-UUID")
> Fixes: 695d08fa94ce ("drbd: rcu_read_[un]lock() for all idr accesses that=
 do not sleep")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Looks correct, thanks.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
