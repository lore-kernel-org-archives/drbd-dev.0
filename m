Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335147;
	b=sO2TSRvKfR4JOwg98sZH4biqTKa++Vea/iFyCWs/GiPYkfSupN6cpqXPFiPAmsj/TfXD
	 MDtwKpHK6rdrZB0n9NZaXNJK4Mt1DcBILDKb1lrPpK8ybskGCHtBCPrajb/jU8PNeqlNc
	 WudcDr9rorobj6IuKtaO15hsqffWZuX9Ww535yZGV9huXb1ViFm8O2qOb5hk4O+UvwvXl
	 7baRuqLi8R6dMA91GxdJT8sCxvAv+MNV0Pngf3+kemVvGBZbmhoDwE55oG7wZOdBWzr2o
	 LQIri/BWuoBWh+NCfsNGKUSwKePK00YSEE/pUJo2/rIeCzcFz/p+w2PmgA8OGle10BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3yHN43PwvyBK5ZjqD6lqV/q6XWhCdSYLTQQLD9UHVHU=;
	b=CcHG0HcxZOD3wVgcMJWskM+cgd9TiRJCtYxIo6hp351aQiKWVm2UrHNqFxWxTndlTZSQ
	 JTyzFZ0MgS3slQikYkeQ+U7WY/3GU8WLRaFQHvBdCvDxxUfvJtNZNE5ouDmgwVw4iP9NT
	 YudEWRP2IGLy3rQS5XIEg3ol99CmUTA9jgx0JlqIfKazwR3Nm4ZB0evqhRKB5M97pVD96
	 M04dOafsGtOLwenfhTWQ6R8o6L7fPpX/J6a8ojdhMbNagTBNEmw+2J3pG9dPAelmxVjFI
	 Uuu1+Kj9WT6dPNU9OBu4BXp2VcGsLQs1aOK4XeTP30/hdj0W2GAAGQhFaxeooMuHLAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y5nnmBo8;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF873606A31A
	for <drbd-dev@lists.linux.dev>; Sun, 27 Dec 2026 01:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF873606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y5nnmBo8
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso8509133c88.0
        for <drbd-dev@lists.linux.dev>; Sat, 26 Dec 2026 17:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798335145; x=1798939945; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yHN43PwvyBK5ZjqD6lqV/q6XWhCdSYLTQQLD9UHVHU=;
        b=Y5nnmBo8KmHa3yiXylhCE0AEL4DYz6XiYR7ij6x7a61Y2CHsov7NDg7fyEDyTN6KNh
         5dwedkTTHUUdI7GGD72IH3YTjtrEvnNFaWBmwfliLVwpEifoB3eVrGNQrEa3/cHYpS5A
         YJnZV2uvM7lfKdouV3/3mldVOMezTHc6Q92OQ9eQD+vgT7jXI+9RVjXlxYsP/mWHaTx4
         QZ2ObalR1Mz4+sICczvocia/VDhUEk3LhVp9Wiw4hbCkDyZI/hJEjnz/1ie4ar171uz5
         BRmUL50m+xRAYDiPP+SJTC27RAv4zelJx/JMYcynnxH04bNYiybTJnH87WQgYeLeW58C
         0LJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335145; x=1798939945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yHN43PwvyBK5ZjqD6lqV/q6XWhCdSYLTQQLD9UHVHU=;
        b=0k6gdJxK5Jw1c2VBVrdPByTfvMRLbOIX/khs/GCt3aLDRDyLhLIij0+tSdNxKPmr7O
         7fj254tTyntYAsEvmOvCKzhzcICZcEytrKFcwquLWd63ac/fHo6sb/YqdAw86yxZa8/k
         9XVIOmv9FFCnh9yYkniTRXxdWbopKoUMXv7eGi438IrB6PQ/SacWIU3RR9W0fTVS6xhx
         Be5YzXgNACabo42UMFP/5wk5jU3y57R4eMUmcVUlkhD8aoLdeKHwCmbX56YFD6aFtAzE
         eVGC05pmdvlpmZQDtyM3ABMASwZmmSJk63N8hd2KOPCqsrG4UAs4yom98XHERibZk16G
         Tw/g==
X-Gm-Message-State: AB4q+uF1173iZmRISIpuPdk/YrUJXDWUiV4+f4Ot+lRPEnyhnFoZsixg
	t9dMuvwoyCGXD42gSKAL8xgBelRWCY+gJ5/qBjBpIDxblnjHP6HVrsRZpM7F8OniLmhqBWGznOF
	18dG+Qq0=
X-Gm-Gg: AZFdTZeDKlHUUfytaV3C5wDdCyB/uxt+OeHMYsT5+IW8+vgDXWlUf4PakhDMA9YLH8r
	OTbxgpWZaM8+NjVKdR3yl7hvNXcLN8KRf8HnpevA2ZxVcJ7fBqk1Gj3HpAE6Ou4swLv9Bt29lR1
	ofSnsZ/RH+nU1dLH1L3/mZVM0GbLoCLpD1WXkvJy5Tyd6FXtZnE0EZDI+YjcWJsqcQqcMDXingO
	1T9YbbNb4ItAGsFSim5Kl6Gqh1Fb6r8rLxoldvX+BxxTIbraA5z/e/lVZN1Zbd18tyAHbkuc0yX
	JOyTrGDpCiwVEzMpuMGd+U28B7YsXnpOy3hgKV5Z+nWCVRhQ0o+2rR+LNTdZNIFmK8PplyGDm+U
	f3RG0+fS5mHGyhvtUeF1zWKR/oOtnfjhIRkog2COLT9xGI+HzCIgV2l92kQzvrtnxOlS17BpWJu
	RFSIVHYjgzA3Yy1yzcJEj96NqmNFPbb+e+yXwn2+DRKg3VEEcUXI1z4u+Wr2XsGyAxOh4Fx6+n+
	K0FyyFwsRj0Gcsb4sXTVkTXPpHjdivClfbXYF9UuSEP+vwIIeAfeF9tp2Khv00w3jFjnIbIJJxZ
	DOJ2MOjJ1JXIw/NfQStj2cc71/VQGiEcHsM3nPfjoX7KhG1FRLNw66xRCgPGKAEI2GKAvY2MJ+v
	dzn/4OM0j75/CXxYU0oG4E4c+FaC3r/2GszYOwpqcbzxmHF9YAz3E7S2fCCBNJFKNhOZnXkqg
X-Received: by 2002:a05:701b:4591:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1c9b731b746mr15180922c88.14.1798335144701;
        Sat, 26 Dec 2026 17:32:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm81267506c88.11.2026.12.26.17.32.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 17:32:24 -0800 (PST)
Message-ID: <4e403afb-27d5-4caa-b4a5-fc6c060c8d9f@kernel.dk>
Date: Sat, 26 Dec 2026 18:32:23 -0700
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
Subject: Re: [PATCH v2] drbd: reject a Negotiating peer state that comes
 before the UUIDs
To: Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
References: <20261227005227.2027811-1-qwe.aldo@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261227005227.2027811-1-qwe.aldo@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Welcome to a 1 week ban on any of your patches, ffs stop sending
a new version within hours of the previous one. I know it's all
LLM and you're not doing anything here, so maybe tell your LLM
that it's always prudent to wait 24-48h before reposting a new
version of a patch. You're just making noise right now.

-- 
Jens Axboe

