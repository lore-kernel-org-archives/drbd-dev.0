Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340368;
	b=3pI00uG1zYOLQRIuLHylMgJAOCxtHcBIutp2SNGbhN4AyFmhayWVW0RCDvLcT215wM03
	 cr+S/oJp4v6PCV6IEr5reojwr4o9gEeIqLF6nOJRUowYGJUk1BtmfRD+nfyHXWlWnZLqF
	 Gr9w9zoZNxCJ3h2NKz/mLs1Jua4AteIO+tG1BCJTP5t2VWzSc2T6ZxpmQI96kj179bwek
	 RkGTEOz+rEsK65/BZ0bnzPBFns3IU+w4mturxpgJYw3MTMXTEQgp4YtoIZXevto0+Ckll
	 /oeyYdkItc5yTc8LgEISQFHmgt/jb9DITHj0s9vxPw6CcGERCg2Kd4Wu+av0Ydm7QDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VovPwHcjpIyPkyc1poI+x81RUc0Wsfxc085lk8/LYgs=;
	b=MP2tzruX+Rl6G1cUtII0IfnJAMU2oxYzRViB/vPXpNGJduZgVGZV4nD8lJAr9cUcww8I
	 cau20ybuFbfFBf3F59nZvpylhqs81ocbwovboxg36KmTY7QxMYqpyuwCVTL1upASq7RR7
	 eCedeIDT4d8N9ce/Pj6CMfaOkx73fcd4u+OeWZ0kh0KqQv/kgxJsYLCV1s5rLtYUjRMwT
	 pxan+YUEMqkQsIl57/ZGMp8EENuaw+VLA87O80CUXall347T+A6s4uJmF8J43kGKBlOTa
	 INq9FcBnp3aVY0ELn6TAS047NbmDaXzHth2uUrPOQ77P4K06f+gIwX16/NGQ2CfHztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=J38SkC3y;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FFA606A31A
	for <drbd-dev@lists.linux.dev>; Sun, 27 Dec 2026 02:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=J38SkC3y
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d6231bbce7so1634220c88.0
        for <drbd-dev@lists.linux.dev>; Sat, 26 Dec 2026 18:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798340367; x=1798945167; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VovPwHcjpIyPkyc1poI+x81RUc0Wsfxc085lk8/LYgs=;
        b=J38SkC3yFH3imTaojUHFl5sAIhuNsNdRetVZRw7fa90Ry4ZqcNVBVn0bOkPaXn3wzj
         vXo7iewRIvTwVJCuAr+Zew1+lkY5CuvhXm2/RUg5Rx6TOxl/apRp1yvrxK5CmxKVUCE0
         tYoJYf18rSUK6WOgqYd/O9cvf+ul7Jat21PtEnh5Ed5sPo+1OHJaq30xEih+OsBoNwB6
         8Qjs6lnWSQqCY2MC83Nn/hCDkWkjNcu9T4ee9wQlhux/yk1FML8jy7yLS+lzow/PdYMs
         AIDxkVEhF2IyyhF6mRRKHP9j8IuGq+3W+o7OdVs9MlbGWEIGqUOo8TfE9xff8zduLnjx
         GwAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340367; x=1798945167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VovPwHcjpIyPkyc1poI+x81RUc0Wsfxc085lk8/LYgs=;
        b=EMJXbd6JHuyA34sLElqC3GC4T0krzwfU86F5OjUxq8edMBy6VCv0j93ns0FhaCjLOC
         M6CQOXvyh0Yaw2zGRJ9s3CEpklmVqsBnVi6BXumSJjgkVMVcK4uLoCb5LIep8QLjTs7B
         K4Zg1JoRjlaIAuCmfmPX5T1C8i/i47GdsPvucsCB+v1CAN3fL1hDgUW9XPtk/XEYs+ik
         F6W6M3wCtrsS6sqP34uiG1yAaJxI09X8xN3EGBnVCAZb3yi/T2bYhXejd9cRgfzCpMkx
         OH2lFhSOjYOSEnuXHCTKWfHKJkUAbJnCOLsmC+9KgMjKp/ZtOX2ihAnX3NRCQHzeBYsl
         TtNA==
X-Forwarded-Encrypted: i=1; AL+hErERKjYEAy4DQaiu+dYk4eIkRwn2q9LSh9sSld/Pwxl7hBCKelq54rrvnWyQWDXNW0BS+nIqTYCL8Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uG4Svaa7kCDsTVMGUecieqUZJ6sW2uhDZ6Qb94jbkRRaFdDXHIm
	lghyf8B3laxN5vqXD7ZdcdzBJGTEt4bL8+i/fqvKUoGGpTyAmSUxjxzrPb0F6RJoPE0=
X-Gm-Gg: AZFdTZdR9LK+EZvvUCMSeGtgh8xRjfdgrfBRYLa3dcndEMX3tDbZJj5ycq2I6gDO4+D
	LXQm+KXMQw0+5/RvL90GAEKWvhhEQo6Qzyhe6lIZ7mtiIKOXoEjhlDevoWrIRAuLdNALMbpt8cH
	Clt2L50M4fC4H6Hr9nhXLSm/KyA0HmUB6+2gxgpL1r7pOEG579NPmi5vCXzEuhpw22Yv3lQhasZ
	2JT9spljUFLrTYelrWwrB4BcAGKp1G4U8ntNWjOaeJ8Rx2TQCwZjPfUVCKBtXafZl5xWwiJhiCM
	gA9Y1tzZTYUgbrg6D5gOh2LGPITdZmghnN5YA/W/h5tWD+VG3XNxLCzIhaFLtYuk/OoIpxzFS7k
	Dli86E8MWhVvIoaaHezjQmg+3sNBr2wjDhZzhO0SJiyclhRmOk3uxCjd8dWi0zqS5MwL3/rKzSV
	a37/jnp+4dzy037OI+2de8ivOabaIK44E1+yo3v/Qp161c1OvJSvtIx6cOkBwZHn4KWkbsNbSAu
	5W0xvxDlBhMhnHDtjhsQEdqTuyTmfsDzUc9RvttazFwR7oO8jp0g79LyRB2pFA2aAkI3QqceeEK
	KXwjIdm57YC+gHMzKzGnBn+M9e+n7fSy92tt4+RYRf5YV6CBdN3nVAy3AjubVjvYGRgcDcD/KrN
	B+/StVUvUHHSPH8kZapaD9EaKETnCLdK47Q1ZlKhYHLgOdA/gz1L5Qmakfp86S1/zOtEVyQZp
X-Received: by 2002:a05:701a:cc22:20b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1c9b7db27f7mr17362170c88.18.1798340366741;
        Sat, 26 Dec 2026 18:59:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77946975c88.8.2026.12.26.18.59.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 18:59:26 -0800 (PST)
Message-ID: <5acc30a1-38bc-4979-87c5-dc7354c283b1@kernel.dk>
Date: Sat, 26 Dec 2026 19:59:25 -0700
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
To: Aldo Ariel <qwe.aldo@gmail.com>
Cc: Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
References: <20261227005227.2027811-1-qwe.aldo@gmail.com>
 <4e403afb-27d5-4caa-b4a5-fc6c060c8d9f@kernel.dk>
 <CAP48Hfu3DyV1YFSifZQAs5Um=_OwWvhkqNegVTLEjxcw6r9-gw@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAP48Hfu3DyV1YFSifZQAs5Um=_OwWvhkqNegVTLEjxcw6r9-gw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 7:51 PM, Aldo Ariel wrote:
> Hi Jens,
> 
> You're right about the reposting cadence. I apologize for sending v2
> only a few hours after v1 and for creating unnecessary noise. I will
> respect the one-week pause and wait at least 24?48 hours before
> posting new revisions in the future. For the record, the KASAN report
> is real and I reproduced the crash locally with the userspace DRBD
> protocol peer described in the commit message. I performed the
> investigation and testing myself; this was not an LLM-generated
> finding. I made a mistake while preparing the first patch and then
> rushed the corrected version instead of waiting. 
> 
> I?ll use the week for more useful things. And tell your LLM to look
> into the error before writing nonsense.

Excuse me? Whenever I send LLM written stuff out, like reviews, it's
clearly marked as such. Your bug report, patch, commit message, and even
the email above this reply is CLEARLY LLM written. If you're going to be
lying about it, then welcome to the block list. Patches and bug reports
are a dime a dozen, literally, these days. Any moron can do it.

Bugger off.

-- 
Jens Axboe
