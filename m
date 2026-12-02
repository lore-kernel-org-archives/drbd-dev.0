Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181437;
	b=KvJQzEQjeF7dUxLEaJEdpo/7phTRpoD8oLoILgI2rA3nPsuQU2jIGSTDxw1u3Jd7Cqg5
	 fouNxdoLbI6zh/CMSoFdDdOKJHSIzL8RUtsPD5IFct1LTx320owSaaoIEHqFIhbFu/5PY
	 yTsJKmoULPEWI1+1ex++IiSYsFRSDQFJEe1aOHQDKCe5y3y6ldWXIKbcgN7K43Z5pTmo8
	 7JAT2UuzBqRtUnQWbOEDFJCVqaWUrYIsemeB+Ih6n6mRZGMIls4Zsv/4iqx7ncEvHgOnf
	 FDKkXhfKuBCVSGJm0t1bI8USxZakUYXR0kXzcG2yhdSxJ6kvb8Or01uulWIKXiGYJyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
	b=eXDSM1gyBgIM6/EyD2j3+m1j8blRLGhz8kU+wL4mTGHC1RLFFDtIPSnD33MdL7soSaN4
	 gPy4Yo9y+tVWm+IrLqPEiss/uyy0dAnDSN4vLe9j4WhwDYNPPVtJEMlbvAknBW11w62eP
	 YlVmbES/3+qmR0Z48nx1CS4nmfHDS3eSrm4fxOrDNZY80DdYaWIGvHys8Q8Hwgh+GzvMT
	 ogU8Xzzw7lx49ZuKFIc3enm8Q6CLthrZrmfkjckQblNdRqKV3w6q5LVTWm9m1OogVdX4G
	 C0FZfTNFjulyaK0h9pnbIIvRp+rkV1Id/hzEM7fbXryX9YL3G7vxJhWEy2mp7fstvyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szWVCak0;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81F060A2625
	for <drbd-dev@lists.linux.dev>; Wed,  2 Dec 2026 03:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81F060A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szWVCak0
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5545455f8f.2
        for <drbd-dev@lists.linux.dev>; Tue, 01 Dec 2026 19:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181435; x=1796786235; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
        b=szWVCak0YvWyg10dNi8gCN8Dqwn5cBQJ5o9KrNmiCNqzl2W4jKAjdD1Hx7ETUbGgSl
         RoTmtHyuNeObwYaFAoIH2657iOTHEQ4Q2jip4VhH0lBdlEkqeg1XkRYEsSGlbZ2ndvJD
         sdJ/K4A6Cloo1Jncc0Xddas3mmhIF3usLaD0YlLPEfXs+PjhR2TpI4lliNwDKmN+SZ8f
         /EMWl4g99Cy63K2jsoaHHqhLax6cqdFq/vEsW2za6WRsbK27/225wv1olU8gLVv717Hb
         SFmcKtMne8KDzjTLuPPO7Il/JJ52AoYzn7KrRv3/JMtMk+in+iOMq5Ts1oeT5EoXM9q7
         i4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181435; x=1796786235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
        b=GUQsN7xPBiwpYPzqr5apErrXI0Mbh777a9Y2v1hUXAXhq1d2yIL3O1MKBZzG1cIit8
         5QyO19/c5qllS5/CsQB64+8qQMssPzQ8ckAPi0IUOrKwfr7jdo0xliyxYkxaduQ4tgqn
         Wp71uVCfZ/UuF+USUmF2toxfAgL8IBzx08WRu1J7kG3xHT0b+vqAOmH+q1OQAIX/QYYU
         JBMOvh4lky4T6Zh38iNtV4mTMbjvbeL9yPrRujP4y/Y99MOO/LtlcdI/LKxVC4EpjcGs
         SQ+FdfPjUuGrZ6KqtCKEa3uOkj7uUaatghbKCguKQbIWCvP515NYZaPT+0wZWQh1aaL1
         Wr/A==
X-Forwarded-Encrypted: i=1; AL+hErEFsUHHo77Aww7+ACwExALRnNDna+PAXKDwP8n/gl2oTpW5MiOvIK8aoPuAewJWy3LmToCi4PS8gg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9juPhBVUuzqyS+APDgJfcjCOff0q+OWtnUgBs+pUsgKOKFX6Yy
	E7u/cQwvhmpLEwQ6V9ZXEJUmjRtkNXvzxCIFYQtPtJ9DZM/3RBeRtkEa
X-Gm-Gg: AZFdTZfTs2u8v+wLl1US7pkEbYo+H85CQtuUrkuc78qDCfpd1LMMe4FQv8V3QB6szsF
	PqYxMrTiwliHpazxIskSy8LB5tJGuv36AUa5XFFGo3s55VuRYWl8a1MQOJyTotd0a+cpdrlxi9g
	+t6mTV9JtADhz5rO7moVUE/SGFYnrpddFlUxASst+TEWvkotPj9Kn4M+I03X/o8Mr5cc+H/YOTk
	woaO0leuhffEsWvVm4Xlz3Af0EUclEE9Uei4Kg0vTdP2u5Ta5SN05HPxhK5EBeZhSvcutgnrX84
	NSQQ1UcdigDb8HoVFpuy2W+mxywVqdatNbPSiS0fXeikxVrs419LfaCo6sBWfi3xgQMu3Pfumzu
	PQJBYFYixSPzRn4wtcRq8Bbnw/6njGLPDDavySj6rOnZ4i3Nj7iiDVIid9AXCFq5zBCS3oFMIA+
	hvpbSP3mKZP8lBwSv3AUUVn5NlvTMSoy7MuqDtxA53yHifDWN3WLoQq9ukEsRc8cwVo+UgblOUV
	N8EXmpbtH73Wrr3ShQqbfJZ+7jKTq21lUiOuiwQPpvQVpzStloYTvfXGRVZ4Lb37/LVqvWSZQ2V
	+fYMlvgmPkRKoIOIjQkjxG4I9evZ/xiCV6wAxQ==
X-Received: by 2002:a05:6000:4205:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4c0c6c33d55mr30451760f8f.55.1796181435212;
        Tue, 01 Dec 2026 19:17:15 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:14 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Jens Axboe <axboe@kernel.dk>,
	drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 08/13] drbd: Use PAGE_SHIFT_MIN in preprocessor checks
Date: Wed,  2 Dec 2026 03:16:29 +0000
Message-ID: <20261202031647.1690622-9-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SHIFT is not a
compile-time constant and cannot be evaluated by the preprocessor.

Check the AL extent/bitmap block relationship in drbd_actlog.c and the
DRBD_MAX_BIO_SIZE limit in drbd_int.h against PAGE_SHIFT_MIN, so that
the build fails if the assumption could be violated by any supported
page size.

Drop the "ambiguous BITS_PER_PAGE" #error from drbd_bitmap.c. It
compared a macro against an expression of PAGE_SHIFT in #if, which can
no longer be evaluated, and it only guarded against a conflicting
definition of BITS_PER_PAGE in other headers.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/drbd/drbd_actlog.c | 2 +-
 drivers/block/drbd/drbd_bitmap.c | 4 ----
 drivers/block/drbd/drbd_int.h    | 2 +-
 3 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/block/drbd/drbd_actlog.c b/drivers/block/drbd/drbd_actlog.c
index b3dbf6c76e98..086b8efce9ae 100644
--- a/drivers/block/drbd/drbd_actlog.c
+++ b/drivers/block/drbd/drbd_actlog.c
@@ -277,7 +277,7 @@ bool drbd_al_begin_io_prepare(struct drbd_device *device, struct drbd_interval *
 	return need_transaction;
 }
 
-#if (PAGE_SHIFT + 3) < (AL_EXTENT_SHIFT - BM_BLOCK_SHIFT)
+#if (PAGE_SHIFT_MIN + 3) < (AL_EXTENT_SHIFT - BM_BLOCK_SHIFT)
 /* Currently BM_BLOCK_SHIFT, BM_EXT_SHIFT and AL_EXTENT_SHIFT
  * are still coupled, or assume too much about their relation.
  * Code below will not work if this is violated.
diff --git a/drivers/block/drbd/drbd_bitmap.c b/drivers/block/drbd/drbd_bitmap.c
index 65ea6ec66bfd..7d715dcaf982 100644
--- a/drivers/block/drbd/drbd_bitmap.c
+++ b/drivers/block/drbd/drbd_bitmap.c
@@ -473,10 +473,6 @@ void drbd_bm_cleanup(struct drbd_device *device)
 #ifndef BITS_PER_PAGE
 #define BITS_PER_PAGE		(1UL << (PAGE_SHIFT + 3))
 #define BITS_PER_PAGE_MASK	(BITS_PER_PAGE - 1)
-#else
-# if BITS_PER_PAGE != (1UL << (PAGE_SHIFT + 3))
-#  error "ambiguous BITS_PER_PAGE"
-# endif
 #endif
 #define BITS_PER_LONG_MASK	(BITS_PER_LONG - 1)
 static int bm_clear_surplus(struct drbd_bitmap *b)
diff --git a/drivers/block/drbd/drbd_int.h b/drivers/block/drbd/drbd_int.h
index 48b45c3142f7..2db7f596a68d 100644
--- a/drivers/block/drbd/drbd_int.h
+++ b/drivers/block/drbd/drbd_int.h
@@ -1261,7 +1261,7 @@ struct bm_extent {
  * A followup commit may allow even bigger BIO sizes,
  * once we thought that through. */
 #define DRBD_MAX_BIO_SIZE (1U << 20)
-#if DRBD_MAX_BIO_SIZE > (BIO_MAX_VECS << PAGE_SHIFT)
+#if DRBD_MAX_BIO_SIZE > (BIO_MAX_VECS << PAGE_SHIFT_MIN)
 #error Architecture not supported: DRBD_MAX_BIO_SIZE > BIO_MAX_SIZE
 #endif
 #define DRBD_MAX_BIO_SIZE_SAFE (1U << 12)       /* Works always = 4k */
