Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798342676;
	b=c1PxTBkBLPlKorHEvEaV5E+o6/gIVedc62h3dlkVFDjZYsjvtP0UWH21l+0rKFdmveUH
	 yqCXxyG76TuMqxqyZbyRDNmTUHpl39Z2S2pEyQjSS31je0nHPiKIeJ+oRgjnRqwC3EwvZ
	 lqSIKaeVeTw339d1lDXyYwn12u8Gsvvm5vxJ5u4h00b+f5jnX8ZEPoDiEbflms/30HsIz
	 H58YfVMw/+AGkG4kPmWoMhyWzdaYY/W+u9HKv7pAlmtzK43IkuTba9onHY8BvP6BluYdl
	 cc7pK8hrZ8HmWbhS+OgHz5clSMYE6S8bu6B7GZo95HsVpRlzQAKP+3mKQ1YK4BfwDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798342676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xGnB2uDSfRUqKOPITLGHGL2fFCIgIjiogrycBHlUCKc=;
	b=DzcDP1xm//tJOv+C/qgVVc/u4FWegySmT9io8DCriZ21YfsoF9JPyKN4W4MC2YNdqk9Z
	 zsXXqDt6jbbkjiuA6VNLaqIjZFdBng8CLoSViVX18ucZFRYlr82G/uAf7fM8OUXbAgmvS
	 9w96yC69je5F/qABl5wwnOZUwO+qu7d4fsWjqSurkxtp8Y4DUONxN7dUl1THOLu8wTC94
	 zOvFVt6y+tESNkxW6opRxv4DwxjShyLOR8NxYihB5KlclKnC62maFQCpFg/1jpC5SZMpw
	 pNKlAPmc3kXzxTqvrTDkUuGLP3hu3qSPFKuQKcXEAJOs5xjmeyS4Ct2DjICofbkKn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gaLCCigF;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A718606A31A
	for <drbd-dev@lists.linux.dev>; Sun, 27 Dec 2026 03:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A718606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gaLCCigF
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5386922eec.1
        for <drbd-dev@lists.linux.dev>; Sat, 26 Dec 2026 19:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798342674; x=1798947474; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGnB2uDSfRUqKOPITLGHGL2fFCIgIjiogrycBHlUCKc=;
        b=gaLCCigFUm2+IU+Wi+BQYwNo1kWJ/mFR0b4GpBSZPc+3dwgA4tgOL7d/YXfuoysN6N
         OUkLipQhXPuA9BOwACX1G7tru9obYJU6AXuhmfEw68pOocC7OPTG0w7CFHmFVrqMYtXn
         u8Q/yjIgIjYWn+X0IT7CzZK36JM2oz0zY77bD6o94O4sTU3UOgY/LGSW0teGnacGKWvr
         Tx3vm8bwWrpo4kUhtP4fzzi7L5UfTcvo23VN8LsRvAzYNzRhCclgbKv2wtS0aXut01me
         ObUmXNgJ7OvIH2R0iBz9CVOb/ANqoejLroKo43QHpUri0jezGnGDeckx/vYLDR2KtpLH
         ze2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798342674; x=1798947474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGnB2uDSfRUqKOPITLGHGL2fFCIgIjiogrycBHlUCKc=;
        b=axoXSDLBarjgkqUAPLgEc9Gv4fXahTKv9iIAK1yXlaC8RtsAy6JCgXwA3SFc2Y0ATb
         cwpULkDZfDhDJJvRUxKGBQut4hUcFsAAWRkmoVjiN24JdHtwEgHIYft8gfl2KP8QUZzT
         FaXvNkHXs7OiY3cBDdXFNeku1ZiCrgZUV94p/yPzzXQSMCbC2lYYgFI8H9vEms6hSzc2
         60xOUT8j3+lDuqf21sG8w2EBQ+q1/5FBiygFR4e9eFiC9YhdbQXp7ufM3s/WLnb/+rta
         GWtvWw7j2kS56oqDK1tIca5LGFywwErL3zEniqFj6JpU4v8JJw5ngmRD1DD/q8adKF/Y
         XCQQ==
X-Forwarded-Encrypted: i=1; AL+hErFYB5fjjt4+etZmHAzDIps0cKrsDX4CDdhtZOcrVnlmt1IgjXBUHV5HGlvUozi38sMGcraeLSkKJw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEL6M08j43zC7ddzXWJJMmLxeXya29ZDmX+UjiZPhzeys3AjY+U
	8Ag6YKTGgLG5jWIaKTZ6dhldo9cP/G5gYUHssSsFw/vVyZGgkyBzz44zLk78HBJPisA=
X-Gm-Gg: AZFdTZdDNVsxRt+0ZqsIL0hfzlGbWFv8ukskGK0SHVjqVZ99UBeHRXUygQi0pXgQ9+8
	dgDS0eY7UreMKruwD3zgPBs6lIlCwQPdPZCpveewyDzxKoJAtND6j9jgglq41/x2zn/gTjTdfnw
	WPXKFiG3X1TS5/+cfAQp4jZ3Sv5oELYIkhoz7+06JIW85kSXcyPS8IUHpBsP7z7FgAT+zi15EII
	AakPOWqBc2bcwKqo3qgxyyq7a74rtO5DEMYK1KpyLm6syrQ4Xzgb6dmJcceOb57jImEWYlOb6hs
	Lhn1pD4Rab/wH1woaD70ESitUXuZSU3UXrAlOXWZT8N0RFwgIuc2Gyps9PnNX0vvWbC9gQJHnM2
	CzeX3sMn4NdtRcCqZqD6UtipjZcQTj3krzl5BRk2IZZhEg9FJ9ZIoi+0lWKyluTjjQ5zFjb2u27
	FPrx9COuaJishquiK0PsV6nPaW1Flvx+NEjkhonEuYtznfM8D3/gcMcsXM5TkKHsKBv5o48Sjzy
	1H8LkNeUh8msTb8vsnZE2zCaVhsdv785OwoiPZblltIhYh8lTt3Yjul3xt+QltYZSJZyG+CoWVh
	Q7tND07JXM3tnhs0opuC6wtGJaHVqWZRa8ayjW3SglYwS1PdjJdbvF0gbMpdFmR8qVYG9GBeBzI
	RdXPzLQlBuKVpfzKhOgNuHxr9cpC6qWWdYO7IWxSwCJGTJR6zB4hk5P0mwn2aH3yth+hrRvcmS9
	4C1ILzdhdZAWAXPkJ/Zw==
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr25989925eec.3.1798342674539;
        Sat, 26 Dec 2026 19:37:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm13953918eec.10.2026.12.26.19.37.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 19:37:54 -0800 (PST)
Message-ID: <69b81b2d-87f9-4cf2-85d0-4987685314dc@kernel.dk>
Date: Sat, 26 Dec 2026 20:37:53 -0700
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
 <5acc30a1-38bc-4979-87c5-dc7354c283b1@kernel.dk>
 <CAP48HfvCVzYS0CFwBejZWRrTvvsx3a3-U8VED9nQ_E0dz56-TQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAP48HfvCVzYS0CFwBejZWRrTvvsx3a3-U8VED9nQ_E0dz56-TQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 8:26 PM, Aldo Ariel wrote:
> Who are you referring to as an "idiot"?

I didn't refer to anyone in particular as an idiot, I referred to the
fact that even a moron with an LLM can find these issues. It requires
ZERO skill. And pretending otherwise, or being dishonest abot it, isn't
a good look.

I expect a modicum of understanding of how the process works, which
includes how replies are done on our mailing list - not top posting.

> I understand that it bothers you when someone finds a security issue
> in the code you maintain. I won't bother you any further; you can keep
> your flawed code. I won't try to fix issues in your code?that?s
> something you should be doing yourself. Any idiot would be capable of
> reading a KASAN report to detect it.

I don't maintain drbd, other people do. I have zero issues with people
reporting issues, in either my code or in other code that I don't
maintain, but that still falls under my umbrella - you may not realize
it, but it happens every day. Has been so for decades, just more so
these days with LLM access. And unfortunately the latter brings in a
bunch of people that think they have discovered something novel and that
clearly is super important, when in practice the next day someone else
will send the same patch. Because that's how these things work.

I suggest you think about that a bit, rather than play butt hurt because
you got caught lying about it.

And since you keep wasting my time, you are now blocked.

-- 
Jens Axboe
