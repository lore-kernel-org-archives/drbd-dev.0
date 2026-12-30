Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648640;
	b=oTtRZ8ZrLkTBw0OhOaKe7oBGj4msF70bFi9cTxBnLNAen2vor1zwDTrvKtnX0edCVpuQ
	 eH1k17coLrOh160SH271nAjzZufSnAAVMMSWlQ8cSbgbvm3YSpbgIymAbOX5IiUsW1KYy
	 Xu9ylm23nNpcRJVZMkdHAR8zw9tasP46/AzkPJnhP3vyhSLUrzjnPX/1XCJL7iM+6OTf0
	 +T75KajmNgrxhuccoVb2VOFKM+6HyyPxBg+b6or2OgVZJQFt9nytwQoSSl+VFRwsY97cj
	 LvieCARavbFIqBkhelkWk8pci2OAw/dkegSmu3TWoarz0hBwdxO2GOJBqFwAyMJAKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=ggOFQhdtc1ywMn4PGqnlkanAmmXEXVeLsoMETjsrgSE=;
	b=U5Fe+ULZ0DW40nlTSt+Obs9YtJ0Z5hBucFotnsJEsNygPNeCSw3YFtpEUBvLYn8Y2zeX
	 bCtjbHMsQjPn6nffcPBbU6t9hMb1hUNcnTI6l1Nft6D382TA4mGvRYGcy1pCKOCU5JLRy
	 HLFRvyzjjOWvkvrgmnXyLK9DSsqlP2aU5dkWJCWh9z3StDu4cAv6FVh/jpK0m7PKQLGDJ
	 HjhblDJB7ylIiuLvFnjUL13HMIM8ybkv7fLRvktOLbDjeEqNNcjDNJ5t/4lox9rYXE/3k
	 qRvjY7r7osbe1/eZsSwwzvT0Ug4dbBUaz2aqQhTidr8TM3XABxznddTEDvF0z2gciIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=NpfWyiaN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A28E606A683
	for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 16:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A28E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=NpfWyiaN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so66791935e9.0
        for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 08:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798648637; x=1799253437; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggOFQhdtc1ywMn4PGqnlkanAmmXEXVeLsoMETjsrgSE=;
        b=NpfWyiaNbvFLAzPK98w1hwk6Jdz/kfUIBAtB9di+6NRP49DM6SIhHddChm3lgFSh5m
         XnWVYUx3BIeq9OPnMUN5gVAubM8p10bq2gKHz51Q20YdaxyTwTYUbWjMvdCDTpXzhPi1
         AUEYNCJV21GJY4tz3Kc47McWAREBTBXWXd2kAbMu2HeaIUKOY2qmy7YijslDrtnvVuI/
         ABhhKrH9EdUa9eOfa9J7ZphO680D4sjROpaDhouIa3ovZDHH4IcRjDrV0p+dMdRRUUwO
         OvyOisLyS5owSIJykjB6J3135R/wjercQ2Qqp8ng3ljv3nUX+o1IbJytt7jSqGFkocXB
         PJOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648637; x=1799253437;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggOFQhdtc1ywMn4PGqnlkanAmmXEXVeLsoMETjsrgSE=;
        b=m8VgiQedz6ntdx7/Vrw7x6oYyZ+8GO61BkEpnUk/m/uN7e2kxh6UCjM9FPe04tf7/Z
         okvYzFtseAY6Q8pchGS4z3c4W7hTYVutJbRHXgHq8B2KQSXNbouU9bh253JZYUrI4a2m
         YOvEemu3yjk/eBSwen9/2feFgiWkvie0gbA1YMXrPqgYKZ5oXbYoEH4vXMqMa5ghqIo2
         0CdDP/udRDcXM41vh2d3eUwpwNf37w3hBchLRaL4YNpMf2E4xbZBLB0AuMvF9uu/xtv5
         P0WYLgq7HEUBrg/T/WBWgJUn0RlM+nAbTOdCSCGbyXKjIgGj7Kr1el4YNnvVCJPV3gC3
         0O1w==
X-Forwarded-Encrypted: i=1; AL+hErH9J24+MzRN41Fw1VgoBNnBOSBDa5lsA7s0ZXbdw5NGA4grkICsVInDTeaBcCLahKN6u89iW8BC3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFRzkjPB7slCZxLCs32KwRimBeq/QavAOcdjjJTD62nLJpW/5Md
	mQraXg8GNWJloRs7DCPDZBgTFIFk+OeH/xLoP8DSKj+g3Gc6806EPRkKCPtbI2df0VQ=
X-Gm-Gg: AZFdTZc+722iKbcLLxZji/O5S/5cWdupw3SYnr7u7mlqlhuY+YDlawwI/b3CZWcgGmJ
	38EBpePM6ROyTOYaabtPCesQ9RN8kuenwajgGwLBiQFh+Hwp7e+ujcfHq1mjH7ET60xFBI+2eqo
	bK/PshPtuMlud2d73Gh3Q3KagRfB7kkcWN+jnJ4lbeSySxhVdBeGHH8ZghlyH/iLhCQ/Nw1z4dG
	/C2pTzX6n4nxuzwWHxzqrX9YXfhhGPH+8PbfEboUPpIzG4fAyhmgf2AQrNlO258SIe+nhiCOYjC
	jdx0A9kic6gQtA6mrzxNL3wjmXpkeL/UXdjX7l2CudNxf3+tAcJFb/i/R+hy/4TCqBQnrYQejHe
	sKaRxmWa6RkeAQIkjRWl+A+1qsZaFQeLKh1PUNMjyLXwQk16FZ6B4iMckQbfTMiPgOB/CihqOoy
	647jNWA8q22TpyCtnw+XGxGX5kD1a6JRkvT8ntsjNWejzFRv6tcyWSfbTFVdSsPRlg8ExJOy4gW
	mBMUJQnLct4KMBHQxyteOW7Dm5GIxS7pcP40CrVp28lwogcJ45R/4ZE5SC5QaoQwprqp3m1Xnn8
	e1+4QQdq775KMdpoIuLj+b8PkKL+8ziYe6JEWuUtGmC/p0WktKcfAuE3lFpyei9Me2eC4Fll7UC
	ZwSb3RE1EAloZ3RW/96plmpVEQBEBMSFMEgd62ug=
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr399077665e9.25.1798648637498;
        Wed, 30 Dec 2026 08:37:17 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm732047495e9.1.2026.12.30.08.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:37:17 -0800 (PST)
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
Date: Wed, 30 Dec 2026 17:37:16 +0100
Message-Id: <DNY7Q8HPV6Z4.17HMPNGA382EH@linbit.com>
Subject: Re: [PATCH] drbd: free the old resync plan after an RCU grace
 period
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "lirongqing" <lirongqing@baidu.com>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>, <urezki@gmail.com>,
 <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261230061705.1899-1-lirongqing@baidu.com>
In-Reply-To: <20261230061705.1899-1-lirongqing@baidu.com>

On Wed Dec 30, 2026 at 7:17 AM CET, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
>
> drbd_nl_chg_disk_opts_doit() publishes a new rs_plan_s with
> rcu_assign_pointer() and then frees the old object with kfree().
> Readers in the resync controller take rcu_read_lock() and both read and
> write through that pointer (fifo_push/fifo_add_val), so freeing it
> immediately can corrupt a recycled slab object.
>
> Free the old plan with kfree_rcu_mightsleep(), the head-less variant of
> kfree_rcu() that needs no rcu_head in struct fifo_buffer, so that the
> object is released only after a grace period.
>
> Fixes: 90c6c2914539 ("drdb: Switch to kvfree_rcu() API")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>

Thanks, looks correct.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
