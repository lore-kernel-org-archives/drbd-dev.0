Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810937;
	b=0HuX2xVKw+YvkLi7c4NsS78wsimuRahBsCtv2nTiWunsQmG86I1JlJQM3/1UQFCu9Nn9
	 UszTAbPt83DZ1ETaOltzyNsRxyNoMmKM7g39sAnR0+rI9AhT7z8h5QdJ/arjxSYLkcRPa
	 cR1U3J0yGZeVPqgazgEYG/O4/+pT6RLURmpb3sAPAhOhYDkRqDFH40a9Wtx3bETL6bKTZ
	 TUCHPF8Vz6RWLzo5i7UQpva+rjnsUvsUaRtF0wOlQzIJleFN94SJuf+FpSculgywdK4S3
	 bqqwkokBtw9746dbFH11JhOiAv34N7UGQ68QEFYf1n1JZxHaqLB+O66yIhUurYkmRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810937;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=prbiVQJPHupBOdgMdjIxorWJki5Fdrnk8Q9xC3PnUs6VPLiKnl24vtM8umyj1wXe0Rd5
	 FavbEkZB0xccRTKGv8CHYuWHFg6MhTvMWxlRATd9PJ3C3PtjQ8QTwhMAGQKfAwcSwD7SO
	 L0jfj+t1FexYuwyccxmucLaViVWyE1cCRumx7n0FJS7NCwqsLHbkd39l95MNVU4BOmjvy
	 XN4A0TNoMt+4UaofibxTWwXsyKk65u8kOBaVdFTuV+fSlQgE6AgCTupjnuc8NuK0qZfxs
	 tFyVgyIZvVYZSW6LRNXEYFOf32RllMNCpFnJjvZu+BltIpEpBuEXKuA5BdhXabvWdIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VFArik3j;
	arc=none smtp.remote-ip=54.240.8.57
Received: from a8-57.smtp-out.amazonses.com (a8-57.smtp-out.amazonses.com [54.240.8.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21887606A31D
	for <drbd-dev@lists.linux.dev>; Wed,  9 Dec 2026 10:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21887606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VFArik3j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810936;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=VFArik3jDCdRXU5sFmtSFLXXYVYsFiWFln6ptqXruPltG2TXq6t+9nPHzLGdjycu
	FDJqrNoFJXZFaAnt47VyTc9Nz5uaI1W3ZqPDrnzkKHsge0oOCEpC7x/Yj1HoZb8bBrd
	7RB9J/L6hGgdMJT3usxVa//lbFjEe6RRkK/PYdpY=
From: Customer Billing <support@mslogicmx.net>
To: drbd-dev@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8C?=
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
Message-ID: <010001a25a470e78-4f133ac1-ee60-4ea2-8023-438a2882a97c-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:08:55 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.57

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
