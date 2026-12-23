Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035285;
	b=J7LZ7n33lOXqWU1T439qli3aXIvmCuqNOEQlge4HAQeL2G2KOJpcZYPxLFWKQ1qhGANL
	 8ZyKSS/qFLfLSc3ielmu4N21bKuFmmtggZymXP5n+qLwgaIonNKv0b7chMqRTlogR2Cq9
	 WStjhnZh9bb+bCoXC97Nb5ZqDr/HNGoLu9aJTaFB5gXNArIglPOHANkgTlHp0AUqwIldg
	 APrtK5+s5A1yo/DwUVeNMpwsTzi9fUKKMjHRuSSh4hZ8/PHGIyF4ls+1MaSGrWje8Qkla
	 /oGI+Pv6U6frhfP6dq6MEXtNmYno7nu79+8HopaZBwyr6F5KZ8UDDJCZEUQgk1IdJlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aJDmkic5ioh4gvazs8qNw2HkDdguuE6L2sim4dmwSrw=;
	b=VyWn8RVGGJni5LdSluPekhWzUcYppC9VRQXr2TkYgoTx0E8VuUgSYcWeLE1iaf26pcK7
	 3nh0EFIa1XgEvwmUShHFWEZdyXqWQAF/1ccb7v5TdK8AJ+20qKRjT8/wfsXNbBy5P6lOS
	 VUbmjKL1n0ZN5rTlwFQXA8Ow/UwvR/p6gfvo9Y977ogQ4HoaQvAezYLHfMa1gtaKXFUvZ
	 Pq9yOslEW5kpfIULjDDEmYzOV7D7/dJUrjsZ4NV6bPqfSfwhITKgC/noZ1/qBmMnncue+
	 g4FedUn/UfVNsXITEmXrnw0CyyO5F5SxVs5tr/OuY+kXdrOfVxxmh1Xi6EwgFOeWaTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="N0/O1yDS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210F3606A33D
	for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 14:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210F3606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=N0/O1yDS
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3606542a12.1
        for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 06:14:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035283; cv=none;
        d=google.com; s=arc-20260327;
        b=k71nlXrjcS80kmDVvoW9X9wj9uYNu/MQIt1aryvzaVvAQyOU7YuFN+GsBE8UqhIMcp
         SacxspMluPkWzWh3rKTd3uv4KInadvnYqCSdUr/I0Exlpz2B0rHA5H6wAAao5eKZAfsE
         PSyPy4srGHrEnbZ9Fzte8eDftYj/ykdZQjpE9pq6fkntfFwCuPGR4VC8OK9Bh+uf7exg
         NoX51wa8cHv4AZlFp8ynnF0oUeJQBzoGiB2X7dMeL6vCGNM23erBCUKEr9wyqV1CHze8
         ZLV5QW8OYfHwWyTU9sDQ/m3Hf0+5cL6WX5vBQY6iHDm736eCb4yWTndTr7snqTtrcb5v
         H+XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aJDmkic5ioh4gvazs8qNw2HkDdguuE6L2sim4dmwSrw=;
        fh=JcCupJqMu+loJdYYOgbMsyLDGT289n3uml4XmJ97JRk=;
        b=WC6BRjVLyizdnnouCgOnK53+6BwqQqjtL4W9nmwDOY26s6Cxeqbnn9l8uvvWGcBOH9
         P0UTtjs+KVNYbCvwWh64UIrns7/mJhVWnAQ2U0qBunAYnMWlGrUz/H4/Nt02DdYVg1V8
         wtioHyvbosL3gG4zzlXXzAPQVnj6lMWigYnA0c7UDzn/ujpqBvvmDFwmD4s07EuPu8PU
         WP8X/KboD5izTjCS1qGRr8kkGWq9dtC+eH6SBCJRusrMPyJP+Lmb0QWE1fokBUS0cc0K
         tYhwbkEyb0+UgoAiHIGLnRG89ueYhIx4MWU+Da8e4BfUCbLtgg9b/KbmDRuHqrGono+l
         qakg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035283; x=1798640083; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJDmkic5ioh4gvazs8qNw2HkDdguuE6L2sim4dmwSrw=;
        b=N0/O1yDSQSEqCo2rHKmEnBG9tSLc/6w2eE3mRHqLRLLA/wMh6WWNKoeUei5/2XWOTr
         soENryxrDZ9b9oU8zi5EMi20koOLfWiZRewMO2csFsxIUtAjV3dSPpiffE9VTWnDYJJb
         nlDoalvJ8vj3elqVlXmneVOUbIEQu31c9dTKq3vlbBeawS3hVDEHrFr0qSlz+MY9RH+G
         iExyYcrr7qr6rSyKmNx04VIGbpNznSc1kbTnoX5/wIZkscjdqa0+ZScj4Bg7nRPO2cEK
         eVjJb28KFxUAiwZbsgydswQ5M01SlUfXdoVcZ9m1isZ94ERwnP6vOKRSRRdVseuFu8e+
         QtjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035283; x=1798640083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJDmkic5ioh4gvazs8qNw2HkDdguuE6L2sim4dmwSrw=;
        b=VZaKa6yf7v8KZop1D6nlxq9oY2u8WgRXvxEvtiZr40575ezZAWRpE/FqQlcR24dB0F
         JUQnwdg4sXqzT+nuu34p8zxOa+ERV87cJpq7xo3ue7yg8wntjwYGwB9JIirc6U7AQ6LN
         4Kwh+PGyF4D+piTZvyfyqqynPRdnKwzok82BfrjTjshcpZjJ6FM5PxVsmkGtXapTIqrk
         72BbMytYKAzJcqY8pVyOzuYA2rk4JXyC8j8N0N9JXSHTJR9KuSaFMvjmZcn8y9kDL0Sq
         yRS8VXT0C1UkqBIfwZPctz4RN+Fen9vCbagx0EkSNZ9B3ef+tPLUD6O7OBwWPYAJs+yn
         Zjzw==
X-Gm-Message-State: AB4q+uGhE+6/aszLB7o1bFEeWg0aObCRH1DR1rK92snKZpNy/qSQEo2G
	2w3xzxxsyqB7O0JHV0aL1gLinEfA8Su2dULeOyl6dPKwj3rTBT2RzXidf7VAKmKaYsIwSihEBTF
	lcwf6k3ULtLmlR3VQYV9vD+bSlCizDFQ4IPOoJcRMpLOJp6IR8b8iArU=
X-Gm-Gg: AZFdTZdm1YSiL/8WwxUhmkDGqvzgmUPEQtBn/+rMhz2vUy4TWBU2NvgAmPOljrXnck8
	eoKGkCqbLIhyRStRdCluETj9TgiSGwdQJmW5HouV0EDJLgyuqNcgUpXwsNnqh0J+2a3FolVuMpv
	FQz2mR69N18KxLhC+gL5UhpWL9gtKOO2kEa58yjJPMYXraZcC39kLI8KxxDlhOBiT43StTiw1U1
	B/P1oecULbBm6O/G/brDG1Sqo6qsmrvArol35UadE2oLBQYhytcEY/mUbmVVvac2qOo4EF9gtJD
	5vsqOIwbox3BySnxzRUSO54gL14odB4w68NBv6bW3eSsFWshmeCRmOIX+NgwsxPnDrNnB42/ZpC
	ink8uLpk6Od5AgHrXMI+unGkp6XHWvop1dre6nYwPMbQJnVut7Qw04KpIxPbs2pt+IazIchEWZE
	I7Ya//4oVRzQiuaMr4TIGE6SVRnhUqUMFJex+UtxDe
X-Received: by 2002:a05:6402:5cd:b0:6d0:5cbf:ec2a with SMTP id
 4fb4d7f45d1cf-6d2fa0d8e40mr3291745a12.0.1798035283427; Wed, 23 Dec 2026
 06:14:43 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261109083221.27965-1-jslaby@suse.cz>
In-Reply-To: <20261109083221.27965-1-jslaby@suse.cz>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:14:32 +0100
X-Gm-Features: Aa3M54qmYmgnrrjsxCyFQvHALowcvlf5_AB3PnsmO2_59OM6-r6HlJOONWCEZWY
Message-ID: <CADGDV=UaMKRtpgz80EuAzkmt8m7Z54FSSbuQNcbqYJoNiMOQWQ@mail.gmail.com>
Subject: Re: [PATCH] drbd/drbd_nl: include umh.h for call_usermodehelper()
To: jslaby@suse.cz
Cc: drbd-dev@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jiri,

Thanks for the patch, and sorry for the late reply. The build problem
with 7.4 is fixed in 9.2.21 and 9.3.5, by commit d6367f6f8d16:

https://github.com/LINBIT/drbd/commit/d6367f6f8d16


Best regards,
Philipp


On Mon, Nov 9, 2026 at 9:37=E2=80=AFAM Jiri Slaby <jslaby@suse.cz> wrote:
>
> To fix build against 7.4:
> drbd_nl.c: In function =E2=80=98drbd_khelper=E2=80=99:
> drbd_nl.c:701:15: error: implicit declaration of function =E2=80=98call_u=
sermodehelper=E2=80=99 [-Wimplicit-function-declaration]
>   701 |         ret =3D call_usermodehelper(drbd_usermode_helper, argv, e=
nvp, UMH_WAIT_PROC);
>       |               ^~~~~~~~~~~~~~~~~~~
> drbd_nl.c:701:69: error: =E2=80=98UMH_WAIT_PROC=E2=80=99 undeclared (firs=
t use in this function)
>   701 |         ret =3D call_usermodehelper(drbd_usermode_helper, argv, e=
nvp, UMH_WAIT_PROC);
>       |                                                                  =
   ^~~~~~~~~~~~~
> drbd_nl.c:701:69: note: each undeclared identifier is reported only once =
for each function it appears in
>
> In 7.4, commit d6bfb4a05aff ("module: Bring includes in linux/kmod.h up
> to date") removed umh.h include from kmod.h.
> ---
>  drbd/drbd_nl.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drbd/drbd_nl.c b/drbd/drbd_nl.c
> index ec9027e973e9..340b7025e148 100644
> --- a/drbd/drbd_nl.c
> +++ b/drbd/drbd_nl.c
> @@ -22,6 +22,7 @@
>  #include <linux/blkpg.h>
>  #include <linux/cpumask.h>
>  #include <linux/random.h>
> +#include <linux/umh.h>
>  #include "drbd_int.h"
>  #include "drbd_protocol.h"
>  #include "drbd_req.h"
> --
> 2.56.0
>
>
