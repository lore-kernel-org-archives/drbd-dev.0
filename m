Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738534;
	b=O/Ev3ay2IEk1OzW1BhV5CSp22a5zXHIGGHBaZIe+IptjGo71wm/PI4Zfk1Lc7q6nPV5s
	 JB+Grk5aF7lk7w8cP5kdcLD6nAKj22bAYXjxD1Az35lqjhyX4n46MC0k8QzpQtrU1EMBG
	 3sMzrwfEk1I18ry+GcALoPMyWphmAjwvoh+2zxMO9jOOzTh3WTsb8iOM3JH9KVikTIprb
	 6gZCBZPinSiF6nR7N1GjuWDyuahV0XaLxk5n7Tnw76IX/hE/lpNA4PYPopHcPXSH2PaoR
	 4ziVP4FCm03b+0fDG5N0DlzJif1SvVAt1/FKVq5RcZsPLURTEqK+ObnzHMAwq5wXcKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
	b=IiH3lHMlvnshTs5kzrpuLM4be21xZ0bDV2QXwglD/40qj3w1xz7xl55HE21sT97Tv05G
	 EvnF3qfEQNP4U+LtKgl8p8PVSh9VSIro9D5H/gdirOlpfKQD4ej0/teLSCr0tq36H9thb
	 jGteuLPU1Oj7jM8AKtI0WPGxZdwZ1fx5YhWjKInjmFkTUHcaFw3M2mjsAu2zimxvOJdqP
	 meHyGlm8nXNd8RvBK8OwZTaLhOhw9XnPWyTSOlDh8iw+8R4M5qnZO1AyKLB6xTNlWinbU
	 g0Ayal+443T4K/NR2piJdykAe0l+Bx2CjRqdxdLcUD29qS7u8bHqsuiONCHHZ9GsM9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RSBQSHZ2;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1573606A696
	for <drbd-dev@lists.linux.dev>; Tue,  8 Dec 2026 14:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1573606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RSBQSHZ2
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c54f99933e8so439197166b.0
        for <drbd-dev@lists.linux.dev>; Tue, 08 Dec 2026 06:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796738532; x=1797343332; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=RSBQSHZ2i+C3fSF2sUdBYowTUsq0AGi1j1oiZv6+jY5w/5V2nBlPWS04QfQkAKztGA
         R9Gxy2czkzJ8C3ayHUB65Nl46YLCalaGSMtqI9jBCoF5mfn9oCESbdrSSTJSQ8mj/fe0
         Q+otG2F/CvARexJBd++V4icR/j+wUQ+19oe8viFpmbvC7Z5zPY3dT092f5Ap+J9eDV0U
         0Akw3jJWAkMLgg80WC5qrcKpQKQhqhL2V9uex0uUUKGk1ejcQczNoHL2w+Hnr8N0rh56
         KDG+kYAjKub/eUe1WueySkQFW9JDqIdRWIseYHZneVjB5XPtC1s4MCMGjmakrnOJ166j
         cOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738532; x=1797343332;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=ETBB3gYLsjDmA8+QXdGJ1f3v0ItF15ryTlSbkElp1h+FPxmR4bbP19MFptJRgFFAga
         YvfLgRm1bopglx8LSfsDRjPC0msiu+S+lutbczPy48bX9GazfVApvC1mg2rwf6HkjuYi
         tII8afJJBWVtpdOXXedIfJvuY2pzLxhjkQ/D/ZxHC6DX9qtQ7whf/RDQnR44qD+UCuBR
         iFO3dCru0tkvDQq5fUbQHKFHdeYKLh8Ds0EZmTleUUqJdFiZ62uTjlnz/N5GBYmchItf
         Q+D/Z9B2bivEV2upYXuoF6bg6cTVnBKt6oic9W6w0za9KNSib+fAOPN/1SBArJxxjMJE
         vhMw==
X-Gm-Message-State: APuU4Z8yVm5mpuvfvjzewBrkgLOPyghDxYHz5CqIjPmAR1CmElB4GtYv
	X567JovOCJ1x4wu3posSkqrdfpIKt/g5WbUor3vyYyX7OCCbuIwTftq4ojuZrH7PpOI=
X-Gm-Gg: AZFdTZflZ4dS9JtIF5Qo8HnfDSAZHr8E47u3ZCNAOTyv4ddMn4at5GOSYNUYmtmT4aB
	w/nQRB8fHpCARDECscl7s9InGBDRs9qO9aThnZ2bDNETyY0JZoQAkDvsBfPp0rIqPa8IPtFoboo
	K1oHvpfCAvdsrQsfnfz5G+/RexpyCq1p0lkApQTBhaGrSXTnF1Uq+XxxMPF7BnpgSHWZQfQUfKv
	thPATrVoQBqpbJzD8/jvn1fZLJEnfNImN5msjGGwg0YgBKPa+Wfr+KsAqGZrjs8xkJxLG3Jb3dF
	GIOCauP+kRgI4y7C1ZMMccYG5Jc6vNY7cmKkWQ3aNTieLPnzsHOZOAA39grB//ZQ6tRo0bHaBgu
	ewWVJsjVPnl4qoioCGylGaVFDxlAMF+PsDzqHOTatYOV8HNnxcks7Fi8osaxMTP5Ttroq8MnpDE
	5fqSTB5j7MLm2yyzA4g6k2Zik0RfghumtbnLj5eTa3p8XMQ8EtN5R/iuJXmYjXi5e00KfUQBfyJ
	d5d5NqoAYo5v0udb7ZsFTh1xSlutMqqsFwc7KWCRyIl4K33fKUHFMyp5p5JuJISxiANXyl6du50
	lr2LBxwuY/nAC7vns1REOHgIrm9c3WPAfjzGZUS9ASc9lofj2rbBi6RLsdvO2B099H5Frz4=
X-Received: by 2002:a17:907:3e20:b0:c55:8c17:377e with SMTP id a640c23a62f3a-c558c173d8dmr99183466b.6.1796738532157;
        Tue, 08 Dec 2026 06:02:12 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm31304520f8f.27.2026.12.08.06.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:02:11 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:10 +0100
From: Christoph =?utf-8?Q?B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
	Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
	kernel-tls-handshake@lists.linux.dev, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-ID: <axgM71ja7qe_czQG@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>, drbd-dev@lists.linux.dev, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179666322281.13885.3137418719651229732.b4-ty@b4>

On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>
>On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
>> As discussed in [0], this is the DRBD 9 rework series, for
>> for-7.x/drbd and linux-next, and later the block tree.
>>
>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>> replication, a transport abstraction with a TCP transport, the new
>> state machine and meta-data format, and an optional DRBD 8.4
>> compatibility layer. The patches are grouped by topic. Some of them are
>> large, because they replace most of a file.
>>
>> [...]
>
>Applied, thanks!
>

Thanks Jens!

Just to make sure we're on the same page on how to proceed: can I infer
from the naming scheme (for-7.5/drbd) that you plan to include this in
the 7.5 merge window? Originally, I think the plan was to only let these
patches sit in -next for a while so they could get some exposure, but
I'm obviously also fine with it landing in 7.5 ;)

Second question that ties into the first point: do you want fixes as 
follow-up patches with Fixes: tags for the above, or should I continue 
to send respins (v6+) if any findings show up?

Thanks,
Christoph
