Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.228.110.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924868;
	b=Bzw55BoMqD2Et/mV4GPOe5LkEqbSgJfeHMaxY9NC0sxP46ulLraREnNMyCeBubsO+mv+
	 KrNpXM1KoLKHI8PsDFt6VJey4hGbLZ/oUtattnyKcZCPRYsBrH46xLFQpNTkQU8Gi/+Ci
	 gazFPtg79V7hT4vDVPp4tX1q4xg6VPwgB8fwhG/qr1Vgm+7r1EBdzAtEY1qXINWGvxwV4
	 27jt9mRatLuNR5kGZucsvsG71zUWCaX9pwNWLczHPqsWmu4Sj7wdZZFD9aRn8dIgwMHPy
	 7lLF+3Qu/gj1rKm7LyEVLLZUaxhphqnuZ4+yUOiUJySI/jpz5QKs3j9PaIbFpxR7VVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924868;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:User-Agent:To:
	 Content-Language:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=mjkIuKvxCexaPWwAvkQHiypZmyuV1GhRA+mlxSMsOK0=;
	b=tOwMt2B+5bmAoRQzZGGW0UjPmqXF+M6Zy/HafrepP96jPTa1F1jxcmRaQLqP0qNVyC4D
	 plLHliasp8crpYbrrNxFzb4qRwDait+7gKZynifmbU+7eg4M8fty4rSuaYHt/T8ILv3t3
	 n15AWaQsXuYhpISghX1+VrxFV9NsdjQFby/IhJyN+1BZ6e9CGc7FPl7oM4Kl2CBfRFqCs
	 Cb1isRwQQPbjf0Epgqu7GMpnpMX9X3RSYiuGCPGqq1WFbhkcqdKeYIIVPMMsaXEQmmssj
	 eUMBuIT/SzY42y4yKRnD1FMxI1ltrTIt9BF1rgc249kbOQ1WffF9cRj5872aKQxzqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nethence.com;
	spf=pass smtp.mailfrom=nethence.com;
	dkim=pass header.d=nethence.com header.i=@nethence.com header.a=rsa-sha256 header.s=aug2022 header.b=ze7G1CId;
	arc=none smtp.remote-ip=91.228.110.41
Received: from mx.nethence.com (mx.nethence.com [91.228.110.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB84A606A31A
	for <drbd-dev@lists.linux.dev>; Thu, 10 Dec 2026 17:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB84A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nethence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nethence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nethence.com header.i=@nethence.com header.a=rsa-sha256 header.s=aug2022 header.b=ze7G1CId
Message-ID: <5eac678d-2889-4c8c-8e59-98c2c383ecc4@nethence.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=nethence.com;
	s=aug2022; t=1796924855;
	bh=xpfqd8z9SGvHvWtXkgwwOhnir1gE+tItJdUjjmTErSY=;
	h=Date:To:From:Subject:From;
	b=ze7G1CIdKRTHKwMj/G7BBV2Tw6sfttCgE5Eh7aTLt9SuYXvAENYJO7Rjz+XJ+NGoa
	 SI/Hbj4DvQY0vkeDyALm+DLhmGP1vTJAmSe6WVv4ZOK1rBXi/RXGwgT0DbNiTA/Qhx
	 ul7CtnXMt8rDKEfh5nAwRKFgiJnrVqqDzp0GVyZfF6LJemZFDDV00lhojCGH/XPKzA
	 5GXDL9UjnngcQQkvgdXWSe5wcrlm5fhp5e0aixPZp6eIo/JusVyqF+oOLSh99o8c/a
	 2wjGn8wgQ0HRHLqz9Dph76xJtWjG2hOyeRRmWRZSa2MWIGIt5ziASUgwJONsXoMDbu
	 GOI0jZRXbbyJQ==
Date: Thu, 10 Dec 2026 20:47:43 +0300
User-Agent: Mozilla Thunderbird
To: drbd-dev@lists.linux.dev
Content-Language: en-US
From: Pierre-Philipp Braun <pbraun@nethence.com>
Subject: the FC lab experiment I can't make
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list

Hello,

this is not yet a feature request really, I need to figure out if my 
idea make sense to begin with.  I've been dreaming about this for a 
while but never took the courage to ask.  I am sorry if it sounds silly.

Would it be possible, theoretically, to have Fibre Channel **instead** 
of RDMA or TCP as transport protocols, and be able to take advantage of 
cheap second hand HBAs?

If so, would the hardware capabilities of those HBAs be actually be 
leveraged and eventually bring better performance than TCP/IP? 
(increased offloading and working on lower layers?)

I have a bunch of QLE2560 QLE2562 and Emulex LPe12002 I would love to 
re-use, and overall, I wonder whether FC, as it's designed to deal with 
raw block-data already, would do a good job for the purpose of resource 
replication in a DRBD v9 cluster, as a new transport (in principle).

Thank you

-elge
