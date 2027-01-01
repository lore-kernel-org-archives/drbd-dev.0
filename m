Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798841955;
	b=Ru/jjPhYRf+auIbo3A761NkjzdqLvZVCERZOpEK8aqQaGBiQVPm76FnyQKk8X/YGZ34B
	 0yeuCFksdrcbkmEXpczH342b32oh3paj5hWKnW0exPELiS9u66N/qqb51V/IeXigAxmyH
	 tVCPCKXSOaEdsqrZoARppAGKiOzpHOPqEgNlwSwAnmZeukFCj2M3xG0pVHf5auFaxEndf
	 ulWDiINu4lY9b2ruqHDz3HgaYoZc2K/0qqb7my6dyd7HF+ibOCRsGCxjJNMwU7oAisGi3
	 8wDtzWTMQiIv21U+nBZzEmh3IEqVdCDBwb65mPsmRB9q/KC0IseWIYEf8GGGiPttWrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841955;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aq+wXSv4+J3sB8+achsKEIS1+VQkOi70bA2A1+wQNVg=;
	b=g05+EeZCSRMsP72CATqUDjZbxzeS8j5HIgsr420b3YbvPjy/4+U+h6EtCWUZqe0iumja
	 WYGb0p3ZpK34UZc7xFw/kRdy7+vVEGFgmJNgcFbbDmDwZsDfaGuZD4KV2C0farRn4I9Lo
	 tHCjCKBOzdQdJTg/zaM+AP+nUXG5ESImjYq7lbqHf6wedyEGYcqR3WCdjX0f6lQhuDjMq
	 fSduDFix9nF6S1zGZgwfVoHexcUAm6wjIdFZ/zuRI82pSCbs2hRQOtN9oBdNjXJgoWkPs
	 +IMhI0Emn+SfQ7Kd0u2Y4UsmywVHDhMf8Tc/FfUT7vXo5hGk4ilcX7dZBzn7C3goScA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OB6vuSxM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C15606A31F;
	Fri,  1 Jan 2027 22:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OB6vuSxM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798841954;
	b=QL3JtzdiiEZZJUvJLWdq2hvA+eyapHsnMll1vkwNFFi9JYrzG+MHuVOQ7443ym5FmSET
	 88rC0wwoVkiTAIAE654tWtCUtZDNht/EVdOxP1zIHP/5KaEXOsrkoOU8qeKX+VXBOIZav
	 q4kKCKHY+Tm77dSwMFmle1zUbj8ciI/Aw9xnOdoDm0knLK6jkWbZmR3abv/5tRT6JNuMh
	 ErIeYuJazitaCRT4sqJfv6P61cuiAYDmh4lEm+IxgGs2Hjk/tuJOSMTyCC1QLcH3rhuI9
	 5FLzwHgAXZ26k+a2+w386Si+HlSpfFw154ra0Fbmem115eMOLVlmo0zjA55CGbHuSjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798841954;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aq+wXSv4+J3sB8+achsKEIS1+VQkOi70bA2A1+wQNVg=;
	b=PVjbmo6eRHF6CdGMSmikxl01CASI3VOnup4Yo4i3eonPQ0ulq+GhC2sPrJij05LspkB2
	 nQImPDomZVnuFMIv+9lPQm3rkZztp1gBcwBeY145nORF7LIc9C3CPRFusV4b1Wzq+Dqe/
	 1KDAJKWHP1TYSW/a5Xqxk3JxuQ3j3iwxk2g9qCnBCpYq7K/+w0B5sBm9O2xGICVsbt0uR
	 Ebyu5mbbGoeRsefCgyMzB1ReQNqrMhyrnmjlTvbHocmIuhKJU3cG2YDyTKmCDN4aluAeB
	 gkAbcsnD6FZTrfXgY9UovZmlCMYE14aqr8eydpWY2uxadDWhvagTiSUgxCJAJ2976hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01FD91F000C4;
	Fri,  1 Jan 2027 22:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841954;
	bh=aq+wXSv4+J3sB8+achsKEIS1+VQkOi70bA2A1+wQNVg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OB6vuSxMFcPt6uAx+SvU8KbGTMkPs2ENBhdeJ/+kZuAy9ClMBWKQ0wEBzS7wzIbSk
	 lD33N1DLsABbVYzUlZug0ynVIGGYGHCtuqxj0dMzbN07xz8p7r1cHSgDi5FzljfLOj
	 gYehYDcSNY6lY79X/QwtLUKDYaXccDY90qvD0LC2sJ2qS4ET8/TaPvM6y04tcK7Hbz
	 ETXQs6GSDW17Q7TSDqhgsMYCv/APVmCkUa1WtpYgeNYIYGwOLvx0/1H7oceAJhrn0z
	 rE96uZ8VJ++KqT5ef7/T2Uq7BjUdhKpqZPr1r9ax1+2921048eFETaEJg0wsrgN90L
	 SvpSYI1YgKVUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C54F5934E;
	Fri,  1 Jan 2027 22:19:13 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH 0/2] drbd: two missing checks on requests from the peer
Date: Fri, 01 Jan 2027 22:19:09 +0000
Message-Id: <20270101-drbd-peer-checks-v1-0-b3f9fec9a6f7@jamessawyer.co.uk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g1kxkWwV5EunJmoqWAlaUtBv
 LvTdvkW/+/gYioO12YHk7e6PtaKcGkgz8M6CWqphkiRKVDAYqngJmKYZ8mLY+RE3I3MLQ1Qs81
 k1M9v2d/+9le6S35+P3AcJ8aV/8V0AAAA
X-Change-ID: 20270101-drbd-peer-checks-27b079f7730a
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798841952; l=1587;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=jpXiJwhtcXn40uotMuxtViKj1+WHySR3I8Ab6sfvoIA=;
 b=KUOi2BBWOhZztUm21QhExFgpu0ohNRK2v7OkTHjVtMII+EYgr3Z0fgKD/qv1qUrK/2q9nyQ41
 4sK16yrUk30ASSlrqCUkUT9DqLF8kUbmhey7fa80KwmlzcWxyzWGrU9
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

Two requests from the peer are not checked well enough in the in-tree
8.4 driver:

- Patch 1: a request beyond the end of the device reaches the backing
  device and fails there. DRBD then detaches the healthy local disk.
- Patch 2: an online verify request crashes the worker when no
  verify-alg is set, which is the default.

A correct peer sends neither. But while a resource waits for its peer,
any host that can reach the port can act as the peer, unless
cram-hmac-alg is set.

Both bugs were reproduced on arm64 (mainline, KASAN) and x86_64 (Ubuntu
7.0 kernel). With the patches, the connection is dropped and the disk
stays attached. Two patched nodes still resync to identical data.

Not tested: a resync that uses P_RS_DEALLOCATED between two real nodes.

From reading the DRBD 9 rework in for-7.5/drbd, it checks the
P_RS_DEALLOCATED range, but still has the sum that can wrap and still
uses verify_tfm without a check in the sender. I did not run it.

I found these bugs and wrote the patches and this text with an AI
assistant (Claude). I have a reproducer and can send it to you
privately.

---
James Sawyer (2):
      drbd: reject peer requests beyond the end of the device
      drbd: reject an online verify request when no verify-alg is set

 drivers/block/drbd/drbd_receiver.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-drbd-peer-checks-27b079f7730a

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


