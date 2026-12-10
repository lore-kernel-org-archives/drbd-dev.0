Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894682;
	b=3jX3SFFO/wx6IZfTjaQdmJb5Fe6GFBVsh5pw2mH/OJuiZSicLLCZsWGSkFqmZyq1DZ/g
	 jg52eg/ES4p82AzlKFEqLu9TOCKbHGvSLAcyGoaaVDPtSLJPvCpN/7z+kYA+uJe3YoseA
	 qXKgAfFeWzZ/SQEWbq6t+ehUnOoYwTXv+LSInHVM/GGonH/6C+rbmKzlk3QiYntVKPNFJ
	 RwY1T4QbgykIuD3fRimzaj6ImTVhx0Gvv8W9NEvLTMuk3/RXJ9VmqbKE1Ye1W3O700DwQ
	 Y5micyoG126OdEOUuHUlD7IdRMJ3kjXEQgYp5a1Lkxas6RJvQTWqpyxBWJHDjXWOH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894682;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=NYXnyMSZmeDw/P84NqN51hZ1UtLjRRrCUZIce2sJvwmF9OX54dK+E9RSeg1T9rhlKOS4
	 EaSQHzc39Pt52bDeW1F6ymlURhFe3ZOBVOioBb14HoYLOWG/uWF1HSwKcIzwQZ4Rhd5nt
	 yM6QCv5eQCYCm4MicdE/qsDp3q+MNQoGRe8VSZCPAaVkHSq8YPBJEJqFeMbkx8LZwXbU7
	 gnnClVwr7EzNzLAZGD93Y5ug8LMUA+DVbctc+ZRaWDkGaEu0IkLbyJTlol60pkHkZe60y
	 iyOQVdiMvzhO5XxauIu5avQQyiTg+fwociDJ5csPOQi12jRks1iNnCEJkW2x205XKew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=ogWFTWIP;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=dLMx5ZbF;
	arc=none smtp.remote-ip=23.251.234.4
Received: from e234-4.smtp-out.ap-northeast-1.amazonses.com (e234-4.smtp-out.ap-northeast-1.amazonses.com [23.251.234.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B39D606A323
	for <drbd-dev@lists.linux.dev>; Thu, 10 Dec 2026 09:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B39D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=ogWFTWIP;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=dLMx5ZbF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894680;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=ogWFTWIPAwHZHMFgRWSkv+XR9VQHMCeufExk2AYeSDm4XQQldsWja9LnYEYTMQq6
	l8bb4SaamgjIjfocze7b0OjP147K8oVteH1cNH4bWQejTx2OSoBEcAmgTjoTtJ8/Z8I
	n4ZVBVghINXOvxdnCCprno8s+GbVJVYN1pQG9YlMSlwnNCYQu4+vur5Pi+jvGLsbPUg
	UgYmgVGsUdEqqgj5fCVe2PPN/XKlE/dCj5XwftWYm7FXSpNv0ADUtNN923QFs2CcYd8
	9pteR6L4e2xR4rn/HP1EH4I7DVQa19fwgcVq7IqPYFw3pQzGgAKsi6+VKWzZxxoirN0
	7oWp5VpC6Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894680;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=dLMx5ZbFJ3PNJfS9lh0EE1v0HbEn0kwiTgnXGDSozw318+nkPxrYUJENAkk84+VO
	+KhTws/n2GL4kVY3JpA5IVepfRjSPlvjqLZ3oJVRtegQ7/FKG+NnidvZQZKRn34Cid3
	7CQTEcVS9o3FTQKrT3fNyNb9d/X8VhapKLimMbys=
From: Customer Care <care@chinamailservice.com>
To: drbd-dev@lists.linux.dev
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8C?=
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f44e6d7-e4052279-d06f-4dc5-8743-2df3cbfbd951-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:24:40 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.4

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8B
