Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816016;
	b=ujGACEXhLb/dsyNyS5iHFgfH6iKaYLOpCNY/vCsQD9hrc3qqmAaRGwFGqFUEp8i3vC99
	 u01QnQnsx6Vx1OLUXUTjAUkx25kIMkLzqGqIAmnQt+y+zydG91EqIRZgtYuxSZENU6fyo
	 VVFhDqGVH/8pND44iA4ylcncYdtjlY6EDPuhb0VlrHpFBNy58qB8kuuVcukzX3GsnE0ls
	 KC+syI2vfNgjU+luKPlagD+rYC65lzfdocdnvJbOlGeiLOZUrppZC1hrJkRj8Hb36q2JE
	 IVriZmG4WqY86VODFEZ51kbq1yeP2SNmq6XHTPKLqjJNgMJivOrtRO/5Y9mlv2ogarQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
	b=5nXyyX6JBxT+TF1JwcdAsjcHVReQ0RDyF11WwRZX6upgliGiY8rZWM1UVF/6mwIVuSSI
	 i+ouCCDw2rmmh5VHBFx0SfNg8B9JcLwnUt3cwHUSS/kGCuR6pR2a2RAZjaHm2XjzvVrEE
	 kzyX3SAOed7+BwO2oVvmuYkVKMxHr/yrRf2eeysgH1bClFUBffttmxhtrMEGqk/Efav8D
	 H1R6LGJS/QVf0o+l+3pDhLcV5NL56R9yh+Oq+0SSWe/+vkqkXHeKl6fpCvfwi7ggpt9kY
	 kRAs2hAGxD/tySkIiSQjbnjbO8Fa8XfCLpSYwldmUmx71qzh2Zv9Og8RPbs4djDwADg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dzWLeET2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F136606A334
	for <drbd-dev@lists.linux.dev>; Wed,  9 Dec 2026 11:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F136606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dzWLeET2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so7819065e9.3
        for <drbd-dev@lists.linux.dev>; Wed, 09 Dec 2026 03:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816015; x=1797420815; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
        b=dzWLeET2wu0w8tu2uSuajLqkj/YM+Q6kVm/BwXxaICmWmZIiop3WDGE4zkIHQ2THYb
         CwE+YzJE1NSGZh0RrqmfxQJn6SYKdbpw6pxXQd8WJ2TrtgUIyTz869ibBEMtoF2Ri3ss
         KBka921fumIcKbQzuEChCJkrKJBD3JxjaeH8KOj5mI1ZzOOKCQKztyANYlaUBk9S9j52
         aDCL+ugjtwbuTHpTT+RNsLmdGirgxRDHPcQmkQLOcUtx4zPsjCEGMXT2Nkgw0GyXM8YP
         eZeiLpNrmMJZIPTscXHKu1D00rO410aRpW7UxFTWI99Ezze+vqG0zFxZi+kBoSpseBA5
         i9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816015; x=1797420815;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
        b=p+LguUBnsH+x3DSNABJQUv4GsbAHrvNe1d03mqVOceYHWlArYQm2U0F74JahXDMnba
         zSgo32iTqRahq5gdppx4vt3wKbErO9GNqtGTEhajQ6gkoxbIwdGtKABGZ4RasX6TVRR3
         +7df435SuctIbfEoGJrwPAVDSHu3NnNr+mXGhlxjN9KUzE+YGWLIxlplxVH4qXomhS6D
         NcDfPO4SbTztEICEpQ1/wvpo5ZirfrBLuM73X9Ww8nmyuwViQsuPlatILuGzzqrmYcAO
         Fl5yZ7g2p8f8btL19Dkl7UkpiFrQmRCm0H+i0vh+L/0/948CommWpXWyEvzGR24J9cR4
         OnKg==
X-Gm-Message-State: APuU4Z8dobxEJG65Z0gLKvTvmTd+jqHVnSh8GokfWjw8WRogyzKBQ0/Z
	kpWeIXeobGpd3o3p9Xvvm5tB0XSfSGdr7QUB+QfKRN12Xdhww+0zfiJLC0gvuVW1Z80=
X-Gm-Gg: AZFdTZdLfsygOH/SHLy2s/9zAr2o9JGCSic9aQ4M4J56hMW2a4QmgvZM1aG8RE9cuhh
	ml9LjEu3DrbTUkWVjTcUG9e9ZXnR4F7iyPVgXu2QQNDkH1CrOWvrgl4olmW308R01WdWlx+Rmqz
	EtjzKN8uY4SgwQr9lYKSLFbMN6hIpeXD9wy+erO7gncYdtUBZrOK8mMkN0M2mAVuoxJ3tWbzv1e
	D5iZJcr+U0IBJBrU2IBajs/axzZJLh/xmPkEbSCEBHEvjiLoE3ffLWULxNYIEKlIHo+RzfHuIwq
	lR8bmb60LgLLiNBXVPT0HbYK0+cy8xLdhWE+HH3m89T9Ak7A/mBnDpnzWXPV7XCn31/l6M38dyt
	vjUwg6TFil03DjAVGxmLKlvcP/V3z728YUV+zaOEDDerFH0alZbHiK9HgZdRdJKP2KrhgYL8HXA
	X4vXLSpcnXdxt6p/dyRsjqjrupF10zOZ0kSnX2r6V6Ftm7S4eeikshGzddDT/0fV7hyse5Sq+L5
	nVaEQ+t0y4qrEOdAoMhGf3I4Q/yEBExam8ZCTMzRzHb6X/a0PExRMlXoiZKL78ptMu3expXtMVt
	nDBl7K7LCD4r4pwIAbhwgZb8T6/HTG6HZb7LcSDLLK2k8p0lEnSBqpEW598f12sMOa0ZiYnamg=
	=
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr47417875e9.29.1796816014992;
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 1/4] drbd: remove the unused page chain helpers
Date: Wed,  9 Dec 2026 12:33:28 +0100
Message-ID: <20261209113331.1837009-2-christoph.boehmwalder@linbit.com>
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

struct drbd_page_chain and its accessors in drbd_transport.h have no
users in the kernel. On 32-bit configurations with a page size above
64 KiB (hexagon or 44x with 256 KiB pages) the struct still breaks the
build of every file that includes the header:

  drivers/block/drbd/drbd_transport.h:477:2: error: "won't work."

Remove the struct, its build-time size check and the accessors.

Fixes: 0139097a9837 ("drbd: add transport layer abstraction")
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_transport.h | 79 -----------------------------
 1 file changed, 79 deletions(-)

diff --git a/drivers/block/drbd/drbd_transport.h b/drivers/block/drbd/drbd_transport.h
index 99a070a5f5f2..6a3e4ae42d08 100644
--- a/drivers/block/drbd/drbd_transport.h
+++ b/drivers/block/drbd/drbd_transport.h
@@ -435,85 +435,6 @@ void drbd_control_data_ready(struct drbd_transport *transport,
 void drbd_control_event(struct drbd_transport *transport,
 			enum drbd_tr_event event);
 
-/*
- * Some helper functions to deal with our page chains.
- */
-/* Our transports may sometimes need to only partially use a page.
- * We need to express that somehow.  Use this struct, and "graft" it into
- * struct page at page->lru.
- *
- * According to include/linux/mm.h:
- *  | A page may be used by anyone else who does a __get_free_page().
- *  | In this case, page_count still tracks the references, and should only
- *  | be used through the normal accessor functions. The top bits of page->flags
- *  | and page->virtual store page management information, but all other fields
- *  | are unused and could be used privately, carefully. The management of this
- *  | page is the responsibility of the one who allocated it, and those who have
- *  | subsequently been given references to it.
- * (we do alloc_page(), that is equivalent).
- *
- * Red Hat struct page is different from upstream (layout and members) :(
- * So I am not too sure about the "all other fields", and it is not as easy to
- * find a place where sizeof(struct drbd_page_chain) would fit on all archs and
- * distribution-changed layouts.
- *
- * But (upstream) struct page also says:
- *  | struct list_head lru;   * ...
- *  |       * Can be used as a generic list
- *  |       * by the page owner.
- *
- * On 32bit, use unsigned short for offset and size,
- * to still fit in sizeof(page->lru).
- */
-
-/* grafted over struct page.lru */
-struct drbd_page_chain {
-	struct page *next;	/* next page in chain, if any */
-#ifdef CONFIG_64BIT
-	unsigned int offset;	/* start offset of data within this page */
-	unsigned int size;	/* number of data bytes within this page */
-#else
-#if PAGE_SIZE > (1U<<16)
-#error "won't work."
-#endif
-	unsigned short offset;	/* start offset of data within this page */
-	unsigned short size;	/* number of data bytes within this page */
-#endif
-};
-
-static inline void dummy_for_buildbug(void)
-{
-	struct page *dummy;
-
-	BUILD_BUG_ON(sizeof(struct drbd_page_chain) > sizeof(dummy->lru));
-}
-
-#define page_chain_next(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->next)
-#define page_chain_size(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->size)
-#define page_chain_offset(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->offset)
-#define set_page_chain_next(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->next = (v))
-#define set_page_chain_size(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->size = (v))
-#define set_page_chain_offset(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->offset = (v))
-#define set_page_chain_next_offset_size(page, n, o, s)			\
-	(*((struct drbd_page_chain *)&(page)->lru) =			\
-		((struct drbd_page_chain){				\
-			.next = (n),					\
-			.offset = (o),					\
-			.size = (s),					\
-		}))
-
-#define page_chain_for_each(page) \
-	for (; page && ({ prefetch(page_chain_next(page)); 1; }); \
-			page = page_chain_next(page))
-#define page_chain_for_each_safe(page, n) \
-	for (; page && ({ n = page_chain_next(page); 1; }); page = n)
-
 #ifndef SK_CAN_REUSE
 /*
  * This constant was introduced by Pavel Emelyanov <xemul@parallels.com> on
-- 
2.56.0

