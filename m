Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655774;
	b=Qg0XyloeQgPc4bYXeqXneTh+ZtuDmezI9B/V1mPyUvMxGFFEyoQI2zdxyvUmbdEC5nM5
	 sr2y+eLZN1quA2GRehP72k6Zlcv7pK6zE2FjISkmxwxV43dpWyr+q0LcP3iN16CCwD6Hw
	 QyBHhrcbf8UgAKp87YKgHmyr5c3XoQCC4gFUBiyYu4KqBYEc84pBnCoSMM8WAh/p8ypcq
	 g0QT5x9I34l/eI2QO6YT0p6gvglq+qv1k6hpLUEzVc50jT9U7H6kKU0V0xo1IAXHpjpxp
	 NMIJm5/mjQ4juZ3mn06d6Yue6Z3VpCrItCzeZG14MsyrRgbYfl6AJgKC08p3TGn4qtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=DD+4j7/0TS6t2ETdpKfOayHhmQWYXwlWLA6YZxCTx/M=;
	b=ohUEXYfE67CavBlVhWGz0Mqhp6UxLU6mPZNrOz/1xthA/3dq4BVp0SHagbQ4AKGymjoz
	 EfO+WkKAiR9JgO8C3VMdr+RLv5yzKfu8PBbMbsvDc9dfqT7XdrBhoLzWleXmDOjXAoZYy
	 ZC7Ljm163hvdnJ/57mgxxqNuxVhim7g5fAt0p6HoVrugVoFQBxaaA4mLHeJ/cN93yje9Y
	 e2EnQgOp3S0HPZejlfGxN1c2YJwK8VGS/hJTM8ySP3oS5smaUQX/g5omz1WbdncMwO5Ok
	 +F/1FDGQiN7bnETHVaOHeNgm50iZNe0JlJpwO8a9RJ3H0LJKySjqXwVFTYvURLz6Bxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=srvk3wz9;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF264606A68A
	for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 18:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF264606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=srvk3wz9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so11663760eec.0
        for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 10:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798655773; x=1799260573; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DD+4j7/0TS6t2ETdpKfOayHhmQWYXwlWLA6YZxCTx/M=;
        b=srvk3wz91in9D79Y1CRHZ51iwmdRDo0o4oyOi8p85kLSwFczqTmyMcXuSUaU5ZwNOS
         1+497CArtZzUXrATjDV6abYAD/NkjNg0z0SVvoQoST0zy6q7Io+tSUkltTKFhQa7HnZs
         AuVCm+Ki76Pyx9tnXTs3smoQb5dPcQUDyIaAaEDo8wiGjH4lkLeMXNPUEA69ZM60Aqt7
         t5FgEg4zx2BBlYAVqdzOMemmfAxF+KnNyuaq8bvP0CmNUZKwlJWO7FJf5P9RmU0fvEj1
         whjC2oEiGm7ni8W+HMRAm7+QPNB00mppL5XKkQkzg/LGRfUwCQkLU0s9NddBZwOrfLGZ
         gSwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655773; x=1799260573;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DD+4j7/0TS6t2ETdpKfOayHhmQWYXwlWLA6YZxCTx/M=;
        b=o9YraPjma7m8SrCK2zrA6e38DS5JgylJDAQoEqFM+N1PJH+QLGA0z3Xk76eo3RHt4/
         iWEPoOU58PJft81/vGQgA063X+tar4aBXJ4wtkR8knX9bDnmhhmXKHBisc/4GhE4ax0D
         /Qm5FivgXkUo5mbkIrC5vCp9vHapWxNhTYwpexNNa4EIJw+UXHd1KhUcvDrVacgyIKuF
         L0GftT2QsZpknvIT4gsRtGoLCmmOyoFo8kJFtn55b9F0Z3Us47GobJrSoh3opdR0410G
         sJSHAbLCO0StrHOpN4cYtgOQ3ytm+0Vni1GkqDeWJ960kGAXK4FgnlwLevsXvnYA2voK
         nuqQ==
X-Forwarded-Encrypted: i=1; AL+hErG0J+Pe6aPiGvIVu8iG+QCr2jXvNG1Xk2M/0Q8prIlj0M7WB6AaogC1CnPIhhem8XweYX6T+8szBw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJ715xWyj8/4hKu3KL97sIg/g+GARPJFvjsiiPfN1ONq3yGsBd
	JBrgemjK8LIsvKWkXu7nRkYXR8HF+8I3cWFvrW5ZT+i80BdDoBVrLVHq9x75yHqvHVw=
X-Gm-Gg: AZFdTZdKzA8rcKEEHYhbOCnZrYZxgCkWlC1nWy4kO6Y/dP5WkDhoBmYm0ldp2es5J9V
	0RK4eTBQOPjTRK84tMnf3O8HgX5IRCjorg9SEgpT3J4IP3a+lY3b+IwCgmC99R/R8Dmu++kScdU
	EXpWsgWkJ9oVwyYz2uOE4PEWh7ljKmW4hf+TiuhUfGylVMn77MukMuC8kVwONAMcOU4BhvrXv0W
	UwBjwduCiQ51QBnFSo4NcHHQsK0VLCvLVziQ3au60e7U8kuiIYv4An4EfZmIHuVX4iiIOhB3sNU
	wPxoBhZa36muQMbnIvZp4jwyDPn8LscUpL1PwwJ2QPMGaDBEZbWz80nO6mmLx2bPz0JmB5JLrMY
	RRgFFD6hVGmAHOWehFIA1xrq3TdSIPoWmAKj0wabX3jZCLiX0oG2QoHUlfvW7Q6zRZbBrc5n6uf
	yAQiNczlAMdr5SrZ46gE7e6eDWJD8vBcrvgy/OPzBeCWV9arAAVz6nrP/GiYbbs0JMGov0G963W
	wiKPM5weMS46Leqw9xmPdufo85ReBx4BjxowjzFxi/x2oyRxHVMK8jYWil+jnyVOyKW3hnJ1HNR
	QtXqN0eVkmJHPunxJ+8Xu4nPmcL2JqJCWXrzdpofXoYCWhMhwTV1+ikR7QPhD5fW7EJFmRN/GgT
	H6m47r6IHzepkQfG6y0mnoXBs4uxwDFKW33svgXWSVzcD17QGTRzgAfLyG69W/vVLFhndYhx3
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr37704024eec.11.1798655772826;
        Wed, 30 Dec 2026 10:36:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm30900724eec.5.2026.12.30.10.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:36:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 urezki@gmail.com, drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 lirongqing <lirongqing@baidu.com>
In-Reply-To: <20261230061705.1899-1-lirongqing@baidu.com>
References: <20261230061705.1899-1-lirongqing@baidu.com>
Subject: Re: [PATCH] drbd: free the old resync plan after an RCU grace
 period
Message-Id: <179865577167.86970.3709032837323202787.b4-ty@b4>
Date: Wed, 30 Dec 2026 11:36:11 -0700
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


On Wed, 30 Dec 2026 14:17:05 +0800, lirongqing wrote:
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
> [...]

Applied, thanks!

[1/1] drbd: free the old resync plan after an RCU grace period
      commit: 948a860b3f23ffdb46457a8b5eda9822a687c5c5

Best regards,
-- 
Jens Axboe



