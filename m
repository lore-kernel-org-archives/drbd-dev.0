Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914552;
	b=cwmUrZQbQ+lCSsuFERMF2xYcex3l4D5Js4QyTgpg7ZprABi4LdC3r7lDnFiuXOko4IU1
	 gUYmMgVnJ4bQB3wTkuW7QQEJ+Awk5XxcQKWkKMPMKm1AiILZi/mpYoNaVp6h+3FnZLCdX
	 1AaLHfqCeBAAjkWKII95n7Yh80iJt09ILfUt0k1h+CuKUdlleF9A/c3IfdBzRdLtCK6Pb
	 J2Lr5cMSehE+jVKIT7w8na7Yrhc7cekTRmVxyaM4yfwWFq7oB0OjUjP9yyb0JHMhDLIZK
	 ClAthz/xnj4G7OEhHbKipW+EG/tONWEDTJ3ozA2RLX1XpT1kMpURO5URh+g9RbarAXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To;
	bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
	b=JyxI6bsSbawgm4R4UQgCBUEzYHvRt7KaqTPgf8e4Si1+QoZNEaX/VFSlJ+q2yjrvp5ux
	 77id/LuIOMF7Eo7DMvXW1eYNHsG2CHlnE2C9INWjI/9wTmzPKpk/1vfKDmq1cI0U5UOwD
	 LTiy9XGWXUzD4af0HgtywtWolRkZdY8NErIDzdzTNERSi7oGQTVSEGmVQhN6Nqd0O75Ix
	 rQO5i1wsWSqJexwsVxxuRjTfoIAV3rV510KSpuDYdlDhlRUVUImAl3tlaJq8kBnkcyLFh
	 PPfp6TwCsIACJ2sNRCfolZGj8Hd7a1E9tRdp9m65PDpIL3rId7IFkNvQtHn8KercFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ae+skXos;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C761606A334
	for <drbd-dev@lists.linux.dev>; Thu, 10 Dec 2026 14:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C761606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ae+skXos
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso473992e87.0
        for <drbd-dev@lists.linux.dev>; Thu, 10 Dec 2026 06:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796914550; x=1797519350; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
        b=ae+skXosW+KYsYIwwTX89niMNlkKJvPy1WASvdzkdJfdwrYyWFazNJrt6ni+22NQpv
         momS9TrENecR/yDAXa6msiTxVxIELJxIbr2gAeADeXhXOwSxqevAFNjGOSsj38gEiBmv
         I1zEMlxM0JeIb2bXXGHGitjreKyvvul4I2FVyGLxhRZCtrw55SAUAiEeu/ZJ1AzJ1fKG
         LpfpVkkQL3nPkVtYTyycdcxaBwPSzmk5RYBXuby4liznUHIniBRcljcMktYetiNw1DeY
         SZARLjXtc6iWXOXq7T21bcgWE3XjLJtI1iXRt7cwCkyPzafqW1VVslDQzsFhjTrnweq2
         YG4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914550; x=1797519350;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
        b=xMupcAHrFHFtf+Q5+KjAnXnbN6IBIWowVMooTyeDcOkSBVP3ib7Kbw5pL8xDK/gwl8
         s36jZlgE+NtMWRZuF3H5nG/hGkr72dW5l6XQR5Z8OmzYqAhMZBcaP3m5UeZS+mLTXVDZ
         ii3dlzuTtFVYgbFzir8BW4ybwP9P7DaFSW2twm906Lrz6dnKNB+JDTtLmNyePuG/Bhic
         Sr9jwiCNA2/4mGvb0oM91TXzp79V3GExVmU2mlnKdVHN/EFtFHE8+DeVTIzH5gcRY6YV
         XNa/tDgM6WOYUMMOaqXEFVRFWDm4i/173q3tJS5qXIUFdhihZpaY6lDQJOTJ/jFQsdnq
         u2sg==
X-Gm-Message-State: AB4q+uEvhOgGYOVsdoGRGEG22VP7R8upNA+yplV5zKzjDZ7I5cQgfSwO
	gz8Srmk7reWaDOITMLywCcM1ON6J0/MTuxA4q0/Z0a1GieYFSkNoRoo2gG+4mWRFf7R+NmzgXtk
	+0cHde/w=
X-Gm-Gg: AZFdTZd22i1eTy6NpWQdb3u2fRb5r6t/d8+eGmoNcfu00AFZQFKgLnPgNFRLHVAi73P
	CiC/hWBD3ucQFRBk8BTIqTkUdMR/wJvkal0CfLITkX7F4BrDW+WCwHuuBH7enbIu5J2GGOd3Eyp
	nuD8NuyNwXQ66Q0VaBuXHnzk3bZ1TCa53EXVl4FPDlu3gZ9F4AhYvRXjWNlyyZj9xNO5ksw/i1L
	2mJf8j+bHU/ljPho27ZunSQ0RWBC6QqKtWOqYQoPWXT1HI1pguNaoqUQ3XYMG/fm4Aof5wKCvKt
	Evy0UiSCl0BrfL5ndhGfWWzgpxNGgkvm6VO2upcgXM4ptrWbrsvz6wtDyMHe2WCJfDre7EDvldu
	29X0OCtqpAFBG5QNpsfHVl8K310ZEy13C2V9rwkClnlpn/ClUdBGINVvqSYz/wQxtYtFlKLglUZ
	qWl2SiEcCK13yo4s4Enum4r2AzsTVdm4qy57xf3MZigcqY5uf5Ms2cF1T2+J8jayMXEINdzpu7Z
	LhaiaisBInwgAwNpEnxSud85xBPeTjPbvrcu/G1BW6ltSWDPdp+vvdNctVKSNG3yTTferYXvFS/
	pA/JsXCO8TQJh3ULgUDZGADtcLxJQuXOKb0jfGdR4kHjfVC0UONEbWbgMuScKTTHjatgNT14
X-Received: by 2002:a05:600c:c093:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bc0ed27e28mr91594105e9.6.1796914539190;
        Thu, 10 Dec 2026 06:55:39 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm90010555e9.15.2026.12.10.06.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:38 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:55:37 +0100
Message-Id: <DNH51IMQLSGN.2ZB4YGBTUTCQN@linbit.com>
Subject: Re: [PATCH v1] drbd: fix use-after-frees of disk_conf and rs_plan_s
 in chg-disk-opts
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Binbin Deng" <18983559317@163.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20260922150104.156635-1-18983559317@163.com>
In-Reply-To: <20260922150104.156635-1-18983559317@163.com>

Sorry for the late reply, but looks good.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
