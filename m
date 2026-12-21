Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829890;
	b=zT8XuIJt9Gf+xkJY1HNUT5DRk/eaYcLPAc+qbkeceOF5SjzVhQ411pW6nI2bJZ5CYVFX
	 h5JMTpog5f2RUkqnFIeQvQ+qlEJ537GWQPkvLm3sZ26Wdsy9j5udFyK8TpF1Hnxk/YnaO
	 NbBeMsBF+Mfm3v4NydAmbMbWleex9OrvygK5AdwOTPsq2kmMul2/dW1tNnHAOkS2ZBWav
	 8IPolszi3cPpXiJE0zz9sr6t3QSJVhPy+uxFw3Rq1jc5V/HvKLmMiR0zNbxSZQnFl6DfR
	 Yu5Wj9NxssKZcYr6Tn+M12+g8mgIhGc21aOd4kBoXRgFu6SNn69jWSvPiDPdmL7lrKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q9n1VxTF2smlT3/vWF+D2if6xwwSMhSlnVYU3PrMF2s=;
	b=Lt0OUzJkkkTmWfoszbtshYZAam4meEppVx8ELIY/NgHePnEHG6g6yWHa26Lg0eM9UYwZ
	 m4iJ/QZ5ATDEXB4nCwSk0kqOXEtClS5MJZqeavqoOvg5zY8D3Gd1ROMpyQ43spYAfMocz
	 KyU/xLTkDBfmd3ZnCPH/4hbbPf1xcy7j2o31oLHm4pW800imrV+wdOE92auj2hUGUT9dj
	 w49lj5ta0O/I+TSxAE/x6DcHu5r2Y6IQaTfzNocav3kEKuGo9a+mpbv/qrWZCK7bLWaXs
	 N5IahyBDE18d1ZjqI16FjxfvMnnrSRu+Z3bep3oo28FinsdpP97tYwlUzCIIYaN75Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlQ2nQ3B;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDA4606A31A
	for <drbd-dev@lists.linux.dev>; Mon, 21 Dec 2026 05:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BDA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlQ2nQ3B
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2529504b3a.0
        for <drbd-dev@lists.linux.dev>; Sun, 20 Dec 2026 21:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829890; x=1798434690; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9n1VxTF2smlT3/vWF+D2if6xwwSMhSlnVYU3PrMF2s=;
        b=MlQ2nQ3BOq8dJ98eiQWLwSbcLv3jZyJhWkfZv1YpFp94Q8Z7RbMjszXTWh9rV6R177
         7QfT+00MR9+eUOk9ejdrBxdS4sHq1Y+T4n/K1NShyu7Lbt1A9Sf+CfIRPYPDaBPfnOBu
         2KsB3epyX3eAvJOcOyvAHIgBfYEbhYcOTkxEE14J9TXiEfqbHb3gWCwovOOBIaD6bEs4
         BxS+4djGT3wwzjavC4BcJRsOXGoCJ2oO93vkasubj7u2tDtnVIZsNpFMjVSLt4TZdAQM
         27WFEoRyiv9Chbm0L6kY+NX/DJPyfXR9vGTomo980vjrePnjCB6sqVe2qxiaWkFt/QX/
         RSSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829890; x=1798434690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9n1VxTF2smlT3/vWF+D2if6xwwSMhSlnVYU3PrMF2s=;
        b=tH0wKmTIlLqb9LE48pf6c7+qP8FBSPIgO8A50Z+/nw34DRVfs+q6OWaGRzr/gam5YF
         nFjn/L8AegXAs4T3vg2iczigGacJzalL718XqMPsJF6vYqO5BuDtRnoS5JccmHzmwjmm
         8aod68VtrxyMwthoLiotRNqnfkp67fddItlXTMJqx0c2cCMUbVAJspZJAXPkPEfnuOWt
         jcJ8C3++bsg5r27wwk5WXoC6c9fgi9nTqz0jIUUzIxW3R6ApelSMZDxZY5aTQ8IySnXw
         TuQlyU5RrVB6pwC1ZKi20R0bvGC3fr/vhOg7S/3HAJEBXMTJYNEVrO66zHanY2kBN/WS
         0BZg==
X-Gm-Message-State: AB4q+uETef8BKZZ9drPMFBlR3+Loxk070E+fYEHW6q/PUHMDvZaFLjdG
	tBuTyMtHv3U/hJKMP+F183y7rsDrpZWhJRHKBHX1nmYUAC7lJ4gI7y70/ev7OCAg
X-Gm-Gg: AZFdTZfDtMrBFKkHjde2C54vWeQVGC0XCVZtnhGV8Weakb9l5gHB2ooO3UMDSRzOmzn
	ZggOzOmRL4h5jKa6ABzhjjbfbbz8F7/mJr1X/73LoDWiB03wd5fmu/3JA2tF7DTxrMbrfEX00v7
	QAbkHHg25B/IEwqC0hPSW8StIpDcqs5ox2qWkNoLK0dPw1I3xcpJG8MsMAcfDycCYwaWRM/kA/t
	b3zDz4T+e8j0IJjf51IGpYtf4JrMIS/XakvcOJGcNRseE1a5dWhUyQ/bH7rxVuOOnsg5CpqpzKA
	380rhwQTidK/PBAxB/3IxyW2GMOrNjapUC9Jq5e4dmscXf/0bwHCi/mrA+cHAIVHjWHZDZUaFDn
	MZWzUXqlmam55TyhGEKLcKzohIsUcmv48zi/ImBEV/iQ+ns+KqAn+oX2tAGaZwSsas9iylLk1BY
	BpAIWd2dIeJldjcMHSWIIRi8i2iMp8VlXQQK6H6oQm/tsn2tQkqHosw4t3WN5N/0eHmJWHjyAU9
	i3RDo8caDhXHxM6BAJKMfW24P+U6JrJYtx8ekWIhkbvOTsgxECunVEaQ8rBvP0iYPJOl9fog16N
	wVs16QbnbFyqvS3mAgjsXVgi0T4U5mnMu9t2jhMqokZj+UlMmCb4PLszc19MQXr/Idl4UX6QBkj
	m
X-Received: by 2002:a05:6a00:1882:b0:8e0:be00:fe5e with SMTP id d2e1a72fcca58-8f245eea733mr4107464b3a.1.1797829889633;
        Sun, 20 Dec 2026 21:11:29 -0800 (PST)
Received: from localhost.localdomain ([219.251.253.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm4236197b3a.54.2026.12.20.21.11.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 21:11:29 -0800 (PST)
From: Kitae Yoo <ryugitae777@gmail.com>
To: drbd-dev@lists.linux.dev
Cc: philipp.reisner@linbit.com,
	christoph.boehmwalder@linbit.com,
	lars.ellenberg@linbit.com
Subject: Re: [RFC PATCH] drbd: re-announce peers-in-sync when an absent peer returns
Date: Mon, 21 Dec 2026 14:11:26 +0900
Message-ID: <20261221051126.39613-1-ryugitae777@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130070339.62536-1-ryugitae777@gmail.com>
References: <20261130070339.62536-1-ryugitae777@gmail.com>
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Gentle ping on this RFC. Thanks for applying the postponed resync start
fix (f05e633fa940) from the same series.

This one covers a peer that was not connected to the resync source
while the resync ran: nothing names it in P_PEERS_IN_SYNC later, so an
Established, UpToDate pair keeps a wrong out-of-sync count until it
reconnects (verify finds no differences; monitoring reads the count).
The patch still applies cleanly to current master (d55a9db2a182).

I saw 79ca07ddc292 ("use the current UUID of the resync end for in-sync
peers") touches the same area but fixes a different case, so I think
this is still needed. If you would rather solve it another way, for
example inside drbd_uuid_resync_finished(), I'm happy to rework it.

Thanks,
Kitae
