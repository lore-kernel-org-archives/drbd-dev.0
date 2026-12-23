Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035147;
	b=podqRUIwa42qFe9SfSYIrZF4ObjPfviLgmDDmU1+UdPVfQiL3ZfM8VkWkJh8NPBvndtY
	 6IL0JGQfb/Y3dGqmr6k+4eYQX9b5UDWL2DUWOzxCjTNRh+iHvJlVe0IHGMmAS1W0hcil5
	 w2c1/hsryYWokWaqpOy8b8RfP0S8rmCKf/NGUoWZK5VAKjEm0zlJ88l6nps2oHDwmBz72
	 hOP2+y8F7g7ceJU/gaRhvH6knR/egKFnnXsA1Wuu/HH7htD8vNR/aBzNjXufs7n04rBcn
	 WMTX7Dg5bIykObDgHKw78SjOIit+cvWJVPmaYVVxxqyW2S3WQCOf1Tkp2a73zJKLi4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
	b=dXjzsCIyBrccfofehvPJArmg3Tvb1SR/6JxjPNJz7Dl0Ot9ii774hyetEmUdIfAve+/F
	 bt9l4nw2lvl3SVGigBn7R4xXxSaIsnU7gzJpXR/5NPPyyLP6qKInAg85tr9gd1ZzXPBhn
	 eHI3ncKrtjOIwlok1WRe55A3A37dTZQgXcNXibQHEAHCBq9uUtD7a/pCxfS/UaqqRdXkS
	 uUY2mCGWD46lXraSOPcwru8mt6F8tybrOvNAJVszlTJTORia65wwRBbF8iJKZOem5TTHf
	 XEs85Ue4tXpK9AVFOdmTOyse+JJ3w7BWvnmBSt5ITp08CcH10c3XTKQZvA7LWeQN3vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="u/WOlvyu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5814D606A333
	for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 14:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5814D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=u/WOlvyu
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2187395a12.1
        for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 06:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035145; cv=none;
        d=google.com; s=arc-20260327;
        b=TV7SYOiPAxvvzSjMucZyf0rsVKtcA/ZkWHyQF5hpV+RoVnHKVy0ViLaSbgXIAgPX2e
         BikYMIZ8dfBQ380m//jm3uVVH4+e8wjWssPm4NINCem9UpA+FKuTXivQ0ZVwzBRxcSBr
         CS+JD180gByMbi6/e3eGlKHF+cSF1U3C6HB487GZBWPFS8UxwGz5SsU1qmKz9y4RRsMU
         GV9DQnOG8BG+e56cv2Ss3e/Ka8cK3G6il32F7gAlFKPrDAhAdNCRmnH9JAZDa65/T2/i
         fap+yh1ILBwXLMcrjXDdMI0lrYk7QSEJHnGgT8ub7pQnOLkyDQFRGJVrQiQ6eaTYd45F
         99aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        fh=BEuv0fT+6TAgGhA3IWBrfmvMZudXddgWKGBwCfg6rI0=;
        b=ZpcfTHx1La1PTmW8igCUEBx7guAMlGSjnBlrwfirIfqFkA8yXK4t5OGquoEQMsLrGH
         ThprpiFmNyBkC2t0X5uirsZUWPP8RDlhwIoozfUFsvV5Wl2BhYoF6EAl+mgvk42qTilf
         HTlDtjyxtp1yWtMmnNbSTdmDAoWnGWq+xtyj7Wf33hvbDoJ6TIxP75xY84fWtYXzg824
         oAFy7mjNAjJNstcXWiSYX12z9d05WMgMo0zHRrJzPIm9TbQNxkM09LEXx/pf9AXGFI9p
         +Pzy8yVMZ7rJIlknPdMddxipbu3gMoPQHPWuJLCItAjY9Gv/K6q8TGVKuJmqraUBhtq8
         464g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035145; x=1798639945; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        b=u/WOlvyu/r2mXOUiSANYT5GifNwyx/wD14eu2TJJcNdvCFxj0a14raxdkWTLAgOxHS
         5vJmV+qUuyUpYRjqUWG7jFtsjSA2rbbX2Z6Mp5zbcQaOAmfAmfG2SqUYfQP+M7y0pZDs
         E7WvbT5u43qO9YrSczDP5DlzGUHv9C8kjd2e3u3I4Cxe5eKJL4ZWHTQ/jccO+W7dqowb
         FsBuY9MXaKPfvvBv0nrrctJrBCTIpFRig461pHh7BQiJouUezHbuAS5EzhzhCIsy5PZu
         Z93qUZCc1wXEYXJPFEGTJWqgk0NfXlFstZ9vhIZHGTZpvsS6M3hf6er1rhCasjoB58wR
         1aKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035145; x=1798639945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        b=llm2XiX91F3vIssGhUetFi87bNPixcFXDkVk/Y4t30i5HEBuYzOxiwgoNiEm52c/tm
         lmhqk+Ce1p6XY4NZO4bAgnfqsN/GIe29RwslHE+L/4DYjMixb/2bqUrpX99bsSTPm83I
         wc9VWQttu3jTXwwfXcc7bkE7aqp91bta/b63zMOLsc/O3pWUgwEq2p5J5zCAr8HioACG
         CPb7U/8mUCk7HL1usmFe+9QWisCPBI+ZYZD8KbDHXWs6hXhoOZy1AuYgpbtI7tJ5Z7IS
         L3fDztNGDHNl4LYYs3OT7T2g3O10p3LMOFAdafxwpdc6oiaP8jGAAqtB5i1L6XeLhssd
         iyIQ==
X-Forwarded-Encrypted: i=1; AL+hErHK/ewmUk0lQZnnol64FNr/N29Ek2Y7y+9G1t1G3GB47jtcSnKDudVA44vpsOcPGJnG95VzDzkGQw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHevvEbcQYohJ3EwQDbUadbURzvgroYzCgvCWieK/x2hBBcanv
	X/uqSSmcjLisaO6LlsFyts+a2jxpKGukVlxa+Mi7iN4sMomIE2bHDurGIJjCQEE+4kze/xLuuAP
	OOMVm4v3rpGfJjPw7IfVTaJacpWp4J91N/2BDfflEBA==
X-Gm-Gg: AZFdTZdZSIUpRlgdS0t0AAm8loQ1hFdeXs6C/ILYbYGx8m0XwjSvrC6TTEX/qWqX7rC
	6JaYnsS6P+Pjj1cBy9bq/VEXiQVXylntu5rOJGWXHb+yyggpqBmFp6/FsaLCWCfEzd2QP/5fbk2
	YmU2MuTdnNrrIvORlkJBnDAhtsAyYZsjIRJhP6hxnz0ZR0dI3EKJpqk6IgWSQCsgo3y9kc2bF7t
	vPXJQluMa7Z6p4XO2e62Egfu0KROk3aMHhYoyJNC6gUzID+huprPX/CGAVc7ANnZxtUu35ummSa
	6s85Oiqjn3eGwnkcDpwvz3k35seZrvVwbSlytxlJ3CCVgEe00GhoubPuvTY/i2j8bJsrS6pa4/I
	UpwjWZ323lEQVoFuAO8NNeM+Gi0c7e2vNcYXzHy3VTkXGG25KcAbBNEHx/BsMaicFz8s3c0znmU
	nVgZCoHO2xkEu2wCLnwQZw+KjpAIGUlx9BOGOwMnMqnz6Et7StsHEmpv++WjQ99Q==
X-Received: by 2002:a05:6402:234c:b0:6d2:9149:4415 with SMTP id
 4fb4d7f45d1cf-6d300086841mr3422993a12.29.1798035144692; Wed, 23 Dec 2026
 06:12:24 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217030831.193-1-dangyuyan0427@gmail.com>
In-Reply-To: <20261217030831.193-1-dangyuyan0427@gmail.com>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:12:12 +0100
X-Gm-Features: Aa3M54oqrHFjVuxJGDEmHe7DdTSfk80ly426cX_T46DpFxaflCOieQabd7aKbzk
Message-ID: <CADGDV=VRdL_y+BqJYTwj0DtdGrLovR_Z07f=f2evz3Or55Dr6A@mail.gmail.com>
Subject: Re: [PATCH next v3] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
To: dangyuyan0427@gmail.com
Cc: christoph.boehmwalder@linbit.com, lars.ellenberg@linbit.com, 
	axboe@kernel.dk, drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yuyan,

Thanks for the patch. Christoph has applied it to the out-of-tree module.
It is commit 5c14331ee519, on drbd-9.2 and on master. It will be part of
9.2.22 and 9.3.6.

https://github.com/LINBIT/drbd/commit/5c14331ee519

Best regards,
Philipp


On Thu, Dec 17, 2026 at 4:08=E2=80=AFAM Yuyan Dang <dangyuyan0427@gmail.com=
> wrote:
>
> In drbd_create_device(), create_peer_device() allocates a default
> peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
>
> However, if a subsequent step in drbd_create_device() fails (for example
> idr_alloc(&resource->devices, ...) returning -ENOSPC when a duplicate
> volume number is requested with a new minor, or
> idr_alloc(&connection->peer_devices, ...) failing), both the
> out_remove_peer_device and out_no_peer_device rollback paths directly
> call kfree(peer_device) instead of free_peer_device(), leaking both
> peer_device->conf and peer_device->rs_plan_s:
>
>   BUG: memory leak
>   unreferenced object 0xff11000028301dc0 (size 32):
>     comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
>     backtrace:
>       __kmalloc_cache_noprof+0x55a/0x720
>       drbd_create_peer_device_default_config+0x45/0x110 drivers/block/drb=
d/drbd_nl.c:4822
>       create_peer_device+0x24a/0xa20 drivers/block/drbd/drbd_main.c:4363
>       drbd_create_device+0x14b8/0x3410 drivers/block/drbd/drbd_main.c:456=
9
>       drbd_adm_new_minor+0x451/0x8b0 drivers/block/drbd/drbd_nl.c:8192
>       drbd2_do+0x63/0x230 drivers/block/drbd/drbd_nl_drbd2.c:1967
>
>   unreferenced object 0xff11000039011d00 (size 128):
>     comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
>     backtrace:
>       __kmalloc_noprof+0x5aa/0x850
>       fifo_alloc+0x22/0xf0
>       adjust_resync_fifo.isra.0+0xc4/0x680
>       drbd_create_peer_device_default_config+0x95/0x110
>       create_peer_device+0x24a/0xa20
>       drbd_create_device+0x14b8/0x3410
>
> Additionally, in drbd_create_peer_device_default_config(), if
> adjust_resync_fifo() fails, the freshly allocated conf is returned
> without being freed.
>
> Use the existing free_peer_device() helper in both rollback paths of
> drbd_create_device(), and free conf on error in
> drbd_create_peer_device_default_config().
>
> Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and m=
ulti-peer")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
> Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
> Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
> ---
> Changes in v3:
>   - Add Fixes tags for both affected commits and Christoph's Reviewed-by =
tag.
>
> Changes in v2:
>   - Resend via git send-email with intact tab indentation and no line
>     wrapping (v1 was whitespace-mangled by webmail).
>
> Reproduction & Verification Notes:
>   1. Create a resource via DRBD2_CMD_RESOURCE_NEW ("r0", node_id=3D0).
>   2. Create a connection via DRBD2_CMD_CONNECTION_NEW ("r0", peer_node_id=
=3D1).
>   3. Create a device via DRBD2_CMD_DEVICE_NEW ("r0", volume=3D0, minor=3D=
0).
>   4. Request a duplicate volume with a new minor via
>      DRBD2_CMD_DEVICE_NEW ("r0", volume=3D0, minor=3D1), which bypasses
>      pre_doit and fails at idr_alloc(&resource->devices, ...) with -ENOSP=
C.
>   5. Tear down the resource via DRBD2_CMD_RESOURCE_DOWN ("r0") and run
>      kmemleak scan.
>
>   Before patch: kmemleak reports unreferenced 32-byte (peer_device->conf)
>   and 128-byte (peer_device->rs_plan_s) objects on every failed call.
>   After patch: kmemleak reports 0 leaks under the exact same reproducer.
>
>  drivers/block/drbd/drbd_main.c | 4 ++--
>  drivers/block/drbd/drbd_nl.c   | 4 +++-
>  2 files changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index e5fb543c3..090ef0148 100644
> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_a=
dm_ctx *adm_ctx, unsigned int
>
>                 idr_remove(&connection->peer_devices, device->vnr);
>                 list_del(&peer_device->peer_devices);
> -               kfree(peer_device);
> +               free_peer_device(peer_device);
>                 kref_put(&connection->kref, drbd_destroy_connection);
>         }
>         idr_remove(&resource->devices, vnr);
> @@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_a=
dm_ctx *adm_ctx, unsigned int
>  out_no_peer_device:
>         list_for_each_entry_safe(peer_device, tmp_peer_device, &peer_devi=
ces, peer_devices) {
>                 list_del(&peer_device->peer_devices);
> -               kfree(peer_device);
> +               free_peer_device(peer_device);
>         }
>
>         __free_page(device->md_io.page);
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index 1e879a3f7..9db0e9f9d 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4825,8 +4825,10 @@ int drbd_create_peer_device_default_config(struct =
drbd_peer_device *peer_device)
>
>         drbd_set_peer_device_conf_defaults(conf);
>         err =3D adjust_resync_fifo(peer_device, conf, NULL);
> -       if (err)
> +       if (err) {
> +               kfree(conf);
>                 return err;
> +       }
>
>         RCU_INIT_POINTER(peer_device->conf, conf);
>
> --
> 2.47.0
