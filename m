Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429235;
	b=n2WWonXhJZTWTuL71yAtznhcQIe97V+/zkbuz2aozIRRqr+/EkstymNZvCGTC4ThNjyW
	 nH9C8Ue2XPs5Lkwlqz8naYjyz2IBI0ve+QhFm/Q4n/3oST+HVpchx0Gc8kDl4jklBojwM
	 pOUYo7smmiEDBGIOUBZpmst2UbIGMVfDHYZ4yeqKOpLWkpSVAStv3nIFQCvtamDHwBct5
	 5CARzI8KVuIcERC7DwE/ZNlRAHq/+Ly+yr/8c/H8kLX44dWNAY5WzqOISBVURT9QDfy2R
	 FEy6cWB0Sy6VISSl/Nx7nVU/rrpu5B1FCaVGOZuhzpq8p1G1gfVpDf5PZrbuTl/B/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
	b=rkYE+xkT/BKIu/WqjtT9HMoqkeoPs20lvP9Wj/Pmrr9b8reIxPqLwnpCy4ZH05i3PfMZ
	 eLp2vb9Q0qkz4wxuZBrHuS8dA1U5QpQegTsuNN9fgNnbBSzmU6pEttPxglF7mrkPX2VeE
	 yekCDiKAXMeZkSGcw4Gy5Yrdx0VgKsDH0GKIWQdBLIcA5a+DvphtqGJYFl+53DpzHWJx5
	 uF4VRcOeXYSJQnA6DL9SMFaVTcGv308N+xfp3g8rJxPCXjSDlbRhPXr6/AdUndvB7qact
	 OFUER6DGm28pPN6DqmnSmZPEGW92dGQv8LunhPHFfRf8q4qRooIivYPk4qDpsV7GH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L1od9gKX;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C71A606A322
	for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C71A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L1od9gKX
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2597431c88.1
        for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797429233; x=1798034033; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=L1od9gKXiTYWcCyNO8Ga5sCdKSRGyTyi+rObErUjGTxLyzfVJKM1e25tpZPIBkKFzX
         /K78TUXaN3//D7/Z3iXxagOcSD+9jk9BRppKfI8JKj3/GujETJGwNqXP2n9YDtxp/Rez
         qiOqI3LUS8MFtvg6aOcMNJorsqKZi2S3v3f1hcLMAOEabiNVxhgfhQeBkKz+hUfa5b/i
         zjxaqIEGS9QRO1J33YT22kSXBcCzdjOF4y1iAdlHJYNE4GkNFikHPQyZIo4HOd+ZI3Vk
         matj24xvqW7HMrwkCX31p5d7Zso3kEr1go7eERej87KDTyu2qHXcG+0olhGzpfZNb/hP
         R1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429233; x=1798034033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=ZIl1gzA1PkPbombu1wOhngegcP2mj7URB90IgGNVlYrHn2LM29hfn6XzTXQMPRMmPX
         jNb4UFMKz7xUvVqdxm6y3mDtduoqBtkRLUYmkiB6WgQWcw90V3FiAeR9QW7bVHpQy9KQ
         wXLo4dnxSA1GfJI14Wd+KCn0bURqFwuhy4nzUsedL8Q1cDkYvjeJI3rx4+BjQ525BZWf
         WktvusLPQ86uR6UYOUtOPeS3HrflrJwaFd5oOPCEQS9Ut85Swducmjy7slfOWT66DGmH
         ZMeEZGsglc8yuARm5oHKPsTrG3EAu4n1vKq6TbR3QoSdzAmfTYVxpz+qPsn9xuVmDAXM
         GTYQ==
X-Gm-Message-State: AB4q+uEzzH+52IY2mQWRjWeAf6aLDs5cqr0Lb07NwtcwiOP8pJTTAVTJ
	AnWGuwCoQ4njZjRHf3Otd4S1ttHFIKmGbAdRbMil3QCXUgWcE1KfS0duD0o9aOQruLo=
X-Gm-Gg: AZFdTZfq11FBQw1gh8CxR0gMtAc1dn7c5CBwzt58Kss4/oP9Mi6G/RT/s+u0evLluk4
	ApNacVoJHLQZ2PAfhZhTTkaKvzAtayentaBHoImyYJRiu4gjjaBLD5rP+Knwg7kO/rAOkA/5xUP
	+qJnHJqFQzHUMT33ChCPkYXknNMO/HaIBd05BekaMGbm1XN/GR8HiTf2PDJnqHDDhWaT8m0jAj3
	Km9h+FIgCeJfeDRacENWDc/+8sS646iOh+nd7eN9l6LdQahN9YgIE9dOrs72OiFhiawYmLthSo5
	F5tjsBR+b8DpQbuWccCULfW5oocJ56L0Dx8OmcQIjNmSFzhLs2qCB+sP2LZ4C6Qbq7Ulbej34Cp
	82nTSxUQSShk0gcsF8wsYEQvzS7+0W4zXqGcqUojvMHBQyYlfIjTLtWLbmobfQFafd/8Qk/N6Bq
	h2pL9znEZT29kRZs5ZV1RKJhXpE1nMqZDCriUkXQW+YYDrswFWQOH2wSnpHuKo7nAjkooKkccVU
	Lk+565PzvmLKLr5ungmXlVxslaXyVd7SBz9di6N424dwDobRMOgrYOhobYvcwRFRVmng6IhSsZD
	WItC/FnQ3eb50Xxqm/n7VR3sGzgdU8nnCjletzXgSFX1ay8kC2KtsIbsKuVhISlwHf5N8cktBdN
	yGzrVnNBRZE8JceAw7rlPuJsllw1alJIV/kAuMtOzf09sn1YwjhhwDsVf9Du87v65JgAHCA==
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr2933793c88.24.1797429233401;
        Wed, 16 Dec 2026 05:53:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm11214073c88.7.2026.12.16.05.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:53:52 -0800 (PST)
Message-ID: <f3de0730-41b5-4d61-9143-e99f032ba392@kernel.dk>
Date: Wed, 16 Dec 2026 06:53:51 -0700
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
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: Christoph Hellwig <hch@infradead.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
 <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
 <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 6:10 AM, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 07:06:48AM -0700, Jens Axboe wrote:
>> Either way is fine, I'd probably prefer follow-up patches for issues in
>> the committed series, and then when you do v6 at some point we can
>> replace the series wholesale with you having folded in the fixes.
> 
> Eventual wholesale patches would be very useful to get a new full Sashiko
> review.  Right now it has so many complaints that looks valid that it's
> hard to track.

Right, but we get wholesale patches start of every cycle when the new
and updated batch goes in. Mid-cycle, follow-up patches are easier to
deal with for me, and easier on the mailing list too rather than get a
new big dump of patches.

-- 
Jens Axboe
