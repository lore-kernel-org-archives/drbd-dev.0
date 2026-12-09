Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816019;
	b=PicUcfR2Wa1Mzrh33zLN2t5YKjzigCi7jyeetL4ZQraPqCvML4/JcqI4R5OnVvJFSsP4
	 ldncLVQtoWqJEKUxxt66V4XVOl0nFjjLFAAZMj+K1+JbsTuQ0YlcGBLOAovLtJFqcoMEK
	 ypMEf6yy64Fuh2sQ8YzMAThoQQQxH2SeNFPBacu0Vlr/wYXaXm1KOwadB9Y0HaJtXb8+G
	 A3zEu6H6DCGExjRwl1Z3QoploymTyI4x3qiWbTp7jdFNOMoaDraJRaybDlZCUWY1F7Jdu
	 gZ9xWO5nZbDb3M7v3Hyo1uEqyMDtxOZSOwaATXQ98SWrpqvapGfZrdcgrSzZ0idmb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
	b=VZFiARZ1Z5RqElrupIK4Fop0Af/1jbI3EKA4PB/3yAPLSwesEaIodXfViyZ8OynPdwu2
	 x2ZsESQ+MYapnalY+GY1gr+eFip9TjgGyjgPvv8ydViUsAD8ZusulH+cYjNtKFt0gY3zn
	 WJrpqmD1IR6GBWXjwq+7eti2N37M3iFc4eT0f0S2IWN8V5iztMos+5jO0EqZDc0uagp2/
	 QLs3OLdLom9Iy7a+/3LE0cA6UnLYj4KUKJHgJ5OleDm5pn/OyoANgW10V2TmzzXo1wwP5
	 OM7GRYv7ABV9rqTENyrOCbaDOYLKNXBiy3wDYhX9E+/NiiwmDctEi306cuW2DSQoFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=XubEtnAj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC9760A2602
	for <drbd-dev@lists.linux.dev>; Wed,  9 Dec 2026 11:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC9760A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=XubEtnAj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so741508f8f.2
        for <drbd-dev@lists.linux.dev>; Wed, 09 Dec 2026 03:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816018; x=1797420818; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
        b=XubEtnAj+/EjvbuPK4KiSknEkIxbRTtL59OPgI+DD3RO9jUAOrpmsUt9hV+99qA391
         4vSRkUIl/kEXkbx3yAXp7RoM3k8Yg+GRSWAP9fLE/SHW3EmcZZ8cr6sG+AWPfFSVyyKh
         WGKTQm+61ceQ9UX7PS3hk7LREWU5Ih0WTgYntfwVBgq3Hh+XsXBNWp3WOa3zcZBPEKyQ
         PXDc/DknOAAKIB8Jt/ws7iwYDsvoBUMjzH/IDfkF7iFLZR7XitiZz1Y04Bojb9HJO7Da
         hGPc24x8SvNCgu6MYqcDVG5ErmfFF1ymxI0bbmODLNKRyNS9pHxw4PK8Y10EFWyjwpbs
         siVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816018; x=1797420818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
        b=G6ZMF0k0G4HjqWmmkGim1Nd+8GW+qKiiNwh8Lil2UK68JH62W7w7rH4YlbxJ6ZXdgA
         ZryXLrXCu9pzYcgEN2mPRabxzAIo3gR9Ix1zA2imfixT5HqNWY1dsAlcl0q6KPppqJhu
         cZDNbMpxNMnLXZj/47wgBuuTeTo9+g5yBS2jkIjeAPEYthXY3ywVSFu9OM0Yt2ZpuHOh
         vaIT88wE6+Bg2ER2eTIwRij+Y6cMJayLM1j9ighIuZkh963QLcKXsbqoWKESf+NB5yzK
         HvQcLCQz8LAnfXB4XgyYNdzytWcFXtR2dOpeluWFZ0g5grk7Y4j4gt1q7Yrtkx5oviZw
         I0bA==
X-Gm-Message-State: AB4q+uGEbE1CsHGZjrzavxEqqq+/kXdKDZVXW3habJcDRXDHHb9Rcxaw
	aV7Bjku4nCRrtCL70BpOSnn2JwgL8xMASBnqjZ5bEyeg9iys7ejZOv3cDKIldAHepUs=
X-Gm-Gg: AZFdTZfrvV8Xs2AeBOmzAk25jg25LXfl0Lv+6HmSyNcvpgC9uowzrYijA5T33k8FV44
	y2pgwTbkwynIGPArjwq3ktTiezwWxujr4PYmIffz6jeDDlV+BKfH3NoIKSfqidbc3PnBUtF66Hg
	/1fODnn1n9VFS0LKOaTlrAMEtppoQIi8MYAtJEhlSvd1zDcz49bK0EDb0CWE6QaqRZJBnW0CrCh
	uDrY/9qG6NZCUNABJx1hnmNMvVdrXur9NgEwrpmvMko2Ww9tsxImk2QZJqE7FyVoKWCpY72zFED
	7oI4s6SOX7raZIH+XG3iYzxvtTlFfWVyy6Qy/hHAf7xbZiTeDWqJUP4biOweXSXVCvYw/Tlv6H8
	3bzWLF/G0kJBmduwx1nx2acYwMH/sEeLPthyshAlKfM09Ul4VKFiHXwCyzRWUEL7RkRT8AJGsj4
	eb7dPG0ArWg6+OUNc/oEvSVAgeCmATzom2IGzGU7St1So8dQCRdcNXbHgvqC0KipOZz3qGExuu+
	8R2+lNhIqgZqDOy8FiD6ERwS4dESXUQc57bTxgwJRSkMtzMM7fvfJffNwVscxPXrtYLqF8o9NYx
	9Vzcgq2wec2Mr3yh7kRTiwHPD9gg4oJkg2h+jnGJJhS4Yqgb+ibSXCVsIF0IWLvQLnbEpTHyAg=
	=
X-Received: by 2002:a05:6000:3101:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4e03fc973e1mr5391038f8f.3.1796816017858;
        Wed, 09 Dec 2026 03:33:37 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:37 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 4/4] drbd: pack the trailing union of struct p_twopc_request
Date: Wed,  9 Dec 2026 12:33:31 +0100
Message-ID: <20261209113331.1837009-5-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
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
Content-Transfer-Encoding: 8bit

The union after nodes_to_reach sits at offset 20, but holds 64-bit
members and so keeps an 8-byte alignment: the outer __packed does not
reach into it. Compilers then access primary_nodes, user_size and the
other members as if they were 8-byte aligned. On strict-alignment
architectures that traps; clang warns with -Wunaligned-access.

Fix this by marking the union __packed. The layout does not change:
sizeof is still 36, and all offsets stay.

Fixes: 4b8615812663 ("drbd: extend wire protocol definitions for DRBD 9")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209033830.p8L0Frod-lkp@intel.com/
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_protocol.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_protocol.h b/drivers/block/drbd/drbd_protocol.h
index 390470e130e6..a97012ba3f22 100644
--- a/drivers/block/drbd/drbd_protocol.h
+++ b/drivers/block/drbd/drbd_protocol.h
@@ -673,7 +673,7 @@ struct p_twopc_request {
 				__be64 exposed_size;
 			};
 		};
-	};
+	} __packed;
 } __packed;
 
 #define TWOPC_HAS_FLAGS     0x80000000 /* For packet dissectors */
-- 
2.56.0

