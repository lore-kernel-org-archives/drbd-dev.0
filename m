Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738812;
	b=zGCCtdzKND1hzo/U2pXXUqr1hn/wP47T9rizREO0k2vMMitdcjVEi5iCr+d1wVABm52R
	 yvBMdPEEdbU+bg8n8/mYzn5jdSV6XCg7WUVVc5g0fxKRzE29fOsgLvqVTP/gxGidELS+O
	 Km64Elq96rRPlsLKwji6s9CNghNJ7DrB5uCpA1RHZAwZMX9OfZHdFOKrVTiIjRR3igNx8
	 aFEbbZ4KAPZwmEv317RTJxgsW4GvMx3KU5FvVjNCVhz5qa68HOq74UN9gvKJ+6PGyQS5m
	 AA5bCmCpERNk0P1VcLis4tPRaIiS3rHVkgD5SXS6eyW8Fxrq9iQOInHuwJdVbdkWKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
	b=nITfHzt6FAXaZEQhsj32gUovEhx/87xpDRxpgHYoL3wC8RfgmZ+11OGiS4yzRSYmURZS
	 xsMNR7NXciyJ6NnFn2JmCASvMv6R6+erbk/5+XEPWk0PjZsMdo2n6w+ocXkns0z/Dspju
	 n7WGPXIYa+jS+GiMXKRaFRyy5YRsDhpo2ZGMoarE8tBBSQrXfmMws0LOAT7toa6+eDjr1
	 TgWX1QqoWLbyOb1/udq8O5ac2jAhlCeE7N31+1hJVPNTvHEsrmIA9idmoRi+UJw5apLsX
	 G1Vo046oEcnYg9smrDQVuljQlNaVF8V7eVProK7D5LN2RqdUP0fzPIYnJXYwgQK59gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JGT8AcUO;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10287606A339
	for <drbd-dev@lists.linux.dev>; Tue,  8 Dec 2026 14:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10287606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JGT8AcUO
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so9372986eec.0
        for <drbd-dev@lists.linux.dev>; Tue, 08 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738810; x=1797343610; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=JGT8AcUOQp6NatEOQtpf2Fp7HoWyTMMujfsS4RWygoYor3bp/n/+YUqICto+APi/n0
         ysEWQLwqIYR4iO5GjZX97QJpXla+PenAJPZyieYOg3TQYWdKSSQKNeYFFCvswiJKQ7xV
         W+vOLJUaygZAz4g6wNRvko/BK+NP77mcfVu6lOiJVl7bsbQiFUPqd3EUkvrii2gYN9Ef
         QKXmqN+sTCzUDZq1lpjX7z1eI5TScWp4wyoPFvA/E+71W8y1eaKbBHPKn9YqbsGQp0SA
         tQOUbvjUk3yutmjFJmH1E2HZ+MHu+k3bmK5UG9XJ7VfjzhFcAlFeKQyUrjsa7HEuxKdK
         Qqcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738810; x=1797343610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=CsiiTbmZv1TmUIcZlc5G8lv/pT1o58ywQnROR4RXxpd3JIFuusFWnv7giy4BCFxJwI
         USikwIX3HqE4uXpVSp5SN0yAy53P/aXgOL4SUP48jkmNg2FTpTvRiPW5Nsk2Ls1laCB1
         zmUOuTP6faJIxufQTwqA8XeDlSOBWcoYcy++bIIeiwtY+QLpSPRCIN/844pQpWsTNYrW
         KOgZabVAgIsBAq97yoL9gEYtbTCNx2pOahcAweHsU0YouHapMDI3N1q8zJaQGh/Sbnhs
         xmMD/hH+5AXUOkE6tUOP3p1dS8jzRXLRS5NiKAA0LHEQdDwEHY5P7ul3ORCMPWcX6ZiB
         FL5Q==
X-Gm-Message-State: AB4q+uFDm8LzmrIab1ixhj6u+MmiYiVisEmrlO/d4xKgg+XqXNRiyHVa
	t+yjYbczbF+HgSMSN1pTLzMQw3niy2matT/AYbOJaK3mCoLHAG5haIyz7eJqHANl0YTdON3aTgI
	KGPc+0u6PTw==
X-Gm-Gg: AZFdTZfdE91m41454dmKBnn6LYWuNrP+QotWDTdP/ELhasBVM9FLGXfDc2HiJs72orD
	p4s/HqiUZSsiQVocj0Ppa3nJ1dYaxPsQ6dudaULy5g3RSi4Kc+bfjmNHhcWIXoznKncy7/HJI1+
	+vjD8DgCtfwEf36CINmxT4a4SBOFJxkC2UpKG+y6xvtVanzFB+vYpAypEOePvJB8xgkiMcD/YzE
	BPpCecI0kXsj27xiD/CcueaksATsUN24tcUgkkaYoswYEcu64tcNJL6ifbyBeZ4p/16W6sVdRbn
	Ho5RuZNnhBACKKONv76FS4AmyFOOcROW1nyeB1L+W3xOuCsG36YdSVO3T55tAkNvldB2rbLTiRN
	1KZRkcZIwWO9z1eOOEnS5MYOBYtiyt4S7/zfJYK44lTfnF+SlfiRTmqSfVWZAa0eF2jjP7kM2U7
	D/D11u8Y1mnWeYfCRdIjt5ZQ5TuDfSuz71GQAW1+UJWnHYGr/E6oLQaxumaS6x6vCXBow5alsSF
	1k/qrVIUkb/4RdEZKYhUZQCaRzlxCYQwCtWZxmrMX6kfnHPsYFaZCcrSnxRd/4kJ90AcjxhNBMJ
	kRrArlr6fOqwupxl7xyOG6xBThfv/Ia4d+a/RyfYWdu32cCpzmooQ4MA1X2b+rsVwEzMzlkoP/Y
	X03E1Bwqu0YSXxlwTslj1PlH5dFC17m3gvyb5Qw6/M5IYIPbpj5cnbnhZIn5o6/OU3ikD
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr14684551eec.11.1796738809893;
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm54974293eec.5.2026.12.08.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Message-ID: <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
Date: Tue, 8 Dec 2026 07:06:48 -0700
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
To: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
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
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axgM71ja7qe_czQG@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:02 AM, Christoph B?hmwalder wrote:
> On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>>
>> On Mon, 07 Dec 2026 00:39:20 +0100, Christoph B?hmwalder wrote:
>>> As discussed in [0], this is the DRBD 9 rework series, for
>>> for-7.x/drbd and linux-next, and later the block tree.
>>>
>>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>>> replication, a transport abstraction with a TCP transport, the new
>>> state machine and meta-data format, and an optional DRBD 8.4
>>> compatibility layer. The patches are grouped by topic. Some of them are
>>> large, because they replace most of a file.
>>>
>>> [...]
>>
>> Applied, thanks!
>>
> 
> Thanks Jens!
> 
> Just to make sure we're on the same page on how to proceed: can I
> infer from the naming scheme (for-7.5/drbd) that you plan to include
> this in the 7.5 merge window? Originally, I think the plan was to only
> let these patches sit in -next for a while so they could get some
> exposure, but I'm obviously also fine with it landing in 7.5 ;)

You can't infer anything from where that goes, I just wanted it to get
some exposure in linux-next. No current plans on including it, I'm going
to let bug reports and you guys drive when it should land.

> Second question that ties into the first point: do you want fixes as
> follow-up patches with Fixes: tags for the above, or should I continue
> to send respins (v6+) if any findings show up?

Either way is fine, I'd probably prefer follow-up patches for issues in
the committed series, and then when you do v6 at some point we can
replace the series wholesale with you having folded in the fixes.


-- 
Jens Axboe
