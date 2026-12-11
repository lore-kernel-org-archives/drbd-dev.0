Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006134;
	b=2imCerQaLe7FjvyPi4/VYtwAgDXwd6u7l1hLxGER/NDhicy1MXqqBFTHZ4euh2SCCzxj
	 wx0i3Emu/QKS8/9+FGvCtuI0Q5UMKrV5Fg5a2bRSRmPhqHZQ9GOu50RjIlejJq5gwHTRg
	 gH/gyocHVb8A16b0XpXq37yaAtNT545xlvpKwl9ucKhEHdWivLDWhhIMxAPpZg2tOB963
	 hRCpGT4Z/gzHyqzRDApVOLRetioxDcp7IyeMX3HxeA+LaxNTiTYXQBFbHr8oxN2YYqBrG
	 K5hscMU2sSePNt85vmwvwvDJft2Q1UnxWP4kQv5aZsNfe+RQqSSXXXdfwsuDOBCokgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
	b=Qczk+QLfkUrMsJCw1wQbJWFteK4LdTbHoSIYJHM64eDT/oM2DKCdWTH85cIAe6OJu0UD
	 YEvvl2BkJtvIH9ESnRQRIKiZKokgeNHvLxY6/Wxo4ZBTJGDZ2n9FRF+SGnOUFeBZUhhGF
	 +4+uahMEzPCrmAP7s8rEh9+4EoDlWboHVAQSZ7MIetrQnOU8Bxy7BWB9X8ums9wwuWu0j
	 xr5lp74LA87v16aH90gSwTu8mHC33w5TMR3Zrof1DyzcPJW/jIm/SyhHhrGzkNKTNinaq
	 lhFUQOuAUkh7i5RnQ+WeWmXoNTG0n7FGYSwnRmNMkfawKUKWt30WiVZkZ7G3igp/SCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ddEo3gTN;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE31606A325
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 16:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE31606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ddEo3gTN
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so579386a91.1
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 08:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006134; x=1797610934; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
        b=ddEo3gTNtiq7NjEq0pQFM4GEU/79i/UoIlFWumddEvq/1OiXNPJFgV/+tTejOHL1Uu
         qT9i9p5qF4X1803taR2wBMOAoCU/FNg5Wp7X8cTIuppexeZZHNWvi6uvx1jlLNrKYyF/
         w7Ggf8OOfQZYK1L64yjDZDELsJArgVhn41+BVnvECXhu/HONoF4rqix6IhNUUqfF1phS
         2/7N5Xzn6IrtQDhkahN/KAYuCxEuyIpQOgpkU3gam/X3z0XrcQDkUPID7UdZbfk0bfmX
         zxhtZuQhqtYOMoDM8LQefksli8A7u1SV9M/UQ3edWXlxV68DauEigNMtwUx525Xxl/x3
         P5/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006134; x=1797610934;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
        b=nToyH1cubCsllBZlvS+WCTSK4ArQdqzXJEaYB37QFY3SkcLv8CN3pYogm95LLBd3kL
         MQJXRm9Bejp9c1ZF1GUQHmxXeNSb5stmWydzfMh/C7bGoZADk6B/gECrAHI8Cbjdat+6
         tL21D/bRk/fu1DrVx9jefuCbTnwqO4ZiLU+IgWh+cEZhrZiODWZBrnNHUsJIrixodobj
         U5OEHvNtqVg8f68FdSCAOXC4BnXMO4dR8OpaHrgSdu1xBcwvWBtBLll+Wu+X6hDTinGt
         xQNBv5ZnR3LX9vHtYSTGZh1oTfjZ00WoMl7He+9J6F26PPzD6theYGhEKAOyhLCM/H8g
         HZgA==
X-Gm-Message-State: AB4q+uGQZtgFNcYjRGxphJhmuu6XLRjmxYBhCxTMguCYfhFOhy/ez/jl
	p4EpxldygvDGAMlEmb4ccDnFaROlJ5BmK0IjKsmG2bfAjDNjkYpjBXTkxNfyI050WiY=
X-Gm-Gg: AZFdTZfeSas1BKmFhDIpr0y5qf6PozQZAyVGvO/FhYeNsXV4agVR/YEl2I/0vqJrQPm
	2PdnCrgri+xMssOEh7kM206Rr9LEYlIOmPpmPvLj51mqbN9YDAEJhoHc9wBMuuPx9jaH26KF4+E
	hKAINRYVRXn4hBHVwhtKtLXkdbszlVz/nA+IlgvNrM/OMU1HjczedCN6bmmN/F86JGA1hIpOHW/
	Rq39duoE9HFJjeFuLJxwOR4YlwLy9oa5eYihE6dMOxsmm5g87WcS/JopB1TFeqjblAQe22VTU03
	xgZ9R9TU/O+fRG3lj5saY6si7CTXnHgvMjkSx8o7vYFoI97tFxCUGypA87OMJJy3bTeTfcx/8HL
	LoBGqFIur0AdU3HO0mSxFa+ljsfa7qtYhgQm+gSZ8EG51Icvb6pHIoIRQgjYHooOhTPkz//Gw66
	bVBsLvnVO2zb9u9t14qj1CN/hl5Ku3hsid3OZpsa94OWVdmkg8Ny2xMOk/VVxB+lbOFBnPe5Alk
	AxDnDzkPuGPWAOBxLfSKENvtKCSR5dLjnxYjdFfr9/TXK5Yxd14HUIE4wAtV4vzF/JQV4oyRbyF
	SCMUGwIaiwEOIy0ZDzaIRMm59uRQP19lU7u8CnnbzHxqMz4v5KeO3T1REAmsZGj221Mz2SHyWhZ
	s3B6hbVvd0Uw4PX2iX+qtmaBcSUz9hzfqMf+RzW7jCh43XHo9
X-Received: by 2002:a17:90b:2886:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8ba1c5554mr2792079a91.1.1797006133612;
        Fri, 11 Dec 2026 08:22:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4369147a91.7.2026.12.11.08.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:22:13 -0800 (PST)
Message-ID: <7d4b258d-9d2b-4e78-a8f1-5c74cf2f9a03@kernel.dk>
Date: Fri, 11 Dec 2026 09:22:12 -0700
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
Subject: Re: [PATCH 0/5] DRBD fixes for 7.5
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>,
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh,
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>,
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/11/26 7:46 AM, Christoph Böhmwalder wrote:
> Hi Jens,
> 
> here are some old DRBD fixes from the list that were never reviewed
> and/or applied, collected into a single series.
> They fix the in-tree (8.4) driver and are based on for-7.5/block.
> 
> These will conflict with the DRBD 9 series currently in for-next.
> In each case the resolution is to take the for-next version.
> The next revision of the DRBD 9 series will be based on a tree
> that contains these patches, so the conflicts will go away then.

I'll just drop the for-7.5/drbd branch, send me a new one
based on the updated for-7.5/block branch and we can stage
it again for test purposes.

-- 
Jens Axboe

