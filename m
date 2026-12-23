Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035228;
	b=Tju/fiKI5lvJs6IqCLhU9pjhL67dJer7CF6tPldqB0Nae+6Y5qvnJLNIHXBxneOBO6yq
	 CAUc8lqpuZTZvuu+CUyRqVmJ/b7LGZFRFwPTo+XUPGM6oQLiWCZpKSUpCd9wKw1tWpmfg
	 cyaEYlCNb13RR9vAZfewjmca41wA9zKFAK/6JOjpE79e3U1VZVJdiyWq9rV0twxs872xj
	 TTVC5fOSr+tQDBSmfPayDbs65ZMZKCW1B1kjxMMNPfrPvb/iF1AhTt2dQRbGqVf3L9ht+
	 GyPAaqBW/eezWEAVI2njad7RL2usxTM1s77WTTmEm0iSYx4s5GG19gD2CrDw8uhJx9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
	b=VGdc+vNgr11POIlAOGLMJ074eHZMlWgkdsbyxlVyVUq7o5ELjTYzZCcr0l0xYIMikL6X
	 O3EGXzDBING+fMq/T6y8RP9ypiGpEi+UYZ9GIvDpUswC6zbk7VOoXamgIfEwgslBHcsRr
	 aoyFiXcqnOzdbVVesCRGb9fU39+tvl1p8n2vyyn9Z7kP5OHM1dj5acltLvntePJCQWVxw
	 KqPsZs8FMPjjBT5iFs8pPH+8mUN50umPWm2BCA5Zxf0ax3TeNviGdYy3sowj5ofa/fc+z
	 Cdx8eFp/lPa+v/PIVuGQJ1NHSYpRnfyyIb97sa6ugFrm9xfmn4D5x9+y42EVt/fBEwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=jpeKaktL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B10606A31F
	for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 14:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=jpeKaktL
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso1415392a12.1
        for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 06:13:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035226; cv=none;
        d=google.com; s=arc-20260327;
        b=Yxm+VZbMUdS8ISGlFFxr1sYjIeXdnCn6hwOsW64qjnls5R5ulR9o3/gzRht4lM4Jtm
         1ZzivD8H5+ZGKq71cUUCVpJ3uEnWsf4/FikhB5WqpkM45TUhFI2WQiVVoZt7KhcfSEbn
         pe5knf4r6MWiKCI6aQqIwadDdR9+rwdYb3yMM0lc/ETplR9raj3cHuilmqTHhgntW8KG
         R5sNrLq0Yt/Tp74GZ7u7F/F9j5OKsiIaf96YxnXwUxTAUtEnRPjCGaojpR4oIAR2jh5s
         tnFO2NfGKlVrk4WXYyufC1G4+Y/b0Rd/irzXzOlEtpJ2iL7dLUVJjCsUPqPuem5XCZ42
         4atw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        fh=QLHqcJwqLwiv/j0kFbwGSkzE4KtZtSe4MpivXxDCgew=;
        b=eA7Q8dES/xiRzCMRlRNHhTdiQM1yUpad4buuUM6bcgc0ZkcfIov0BV3edYSr1bpCCj
         bAQPIb9jAm+VkwRvYlRyVA7hDzFqljtzPc00VFcbdmr5eMBcFv5z+iCHX1j0bhfAGOoY
         t1vTCesDLQE9sZAdspSQo1islRc6e6dhf124R0C2zc3QTGoqyLaM777sQjLId5xLjmQ/
         v6nAEa17caiEsmQkgALMaqQqwF0YuW4MGlJI0DL9nWVw/9CxYalf2QwH3c6yXec/YUxR
         6/sIta5U0VXinD1R4scybbRNW9qcH/ukXaipHZS3/a6eSEndRHD6Ct41LAy6R4YpZ++R
         sEng==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035226; x=1798640026; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        b=jpeKaktLULKFN12IBLzRfHJgXZU+ZeBLtH7yWnOocUPMAvDeT409hLwmh0qcR8EgAA
         2/DTpzad7W1ZW0QPxdqWjDzm0tpx0nFucUVyIDvllElPLJdMT5nr5AnjcCa3HJW0mp45
         z+lblUgqdjgckW739dU/3Q6XISEQrZ1JIJBuJKX6cBCracmsp6T3D/FinIKc3S0U7njk
         Twet6/Hv9UjNmECR7h7jWWlANBV3mvqfOzFLTlTLxwl34Pb3s8t20QRWeVD0HCSZQR/y
         PKvbFrOce/D3MPTjk2XMEceWjLE2IvWjEMFrWJ//1sqhcm+wExJQ6nO+cI1zjB+N2GZc
         K/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035226; x=1798640026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        b=AgroqkwtYXYlchodgtF8Okhg8uYvG2HuKzvWX0FJt2N5Ft30FB0CB2yXuIG8wd+xD0
         uXMX2kgdZ5Zyu3ShmTfnRE6WOtGKa450zxr3neDvb9AL+Ppc4krrPAklbgab3umnmR1J
         olIwffhAvfpc7+kjFZ77Iai/piReUBwDNdmzj6o9EU8QgoE1LP8RL+QOYb7ydcKrlLGU
         kP3QNVrBtzsfmnTXUwxcqHWuhKyuYx3EUWLQFnWJERCaiNSaW8zzQfdBJmlBlUFM1dfz
         v/NiufAk0R4YECcQBO7KL16bFh+bntoUX49edfJBL8O/dMH2mv+ucKy2bEUcHWsbHOfT
         DReg==
X-Forwarded-Encrypted: i=1; AL+hErFssa693o17qB1NzHMrz3FIFXeQsJiBYWTWJOgFHVkWlHfvPvK31/FZuQzQVWurBx3zC+axBR6o+w==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1okVt9kM1693uEYBMaZYv8h+09tG7G+4Jpvrgip9/zcdPS42t
	xQrDFnXbTmX9x972LFG8Mr5kpFGa/ObbTDJX7DxBIpDp9RI3mVSeWe5xmdbYsmGoW8mI/u+snmd
	ZmqG1hYNcBN8uozvrqgRTepj/IQZdPPeYGr7LuepcmQ==
X-Gm-Gg: AZFdTZcipbR9QfED9QpgqK6rYhwGGQWll9rPjUTF0R4kNs/+CCTMF9NxB7HT3hzH68Y
	aPP4PpN4cEYUlChpebzkR3IgRlbk+FQV04/sprVpxuV6mBX2ssfjIS9jv2SKj5lwXaZYl81rLWM
	mJPuIiI8Ju0QsUYk+H3U4G3hE3cw/GOgFqYFJUFWpX59W1g8/SezZXgbuJaYY68Uvww5aM4Q4Ya
	uf2w/SIgwRzs3oyNCch31oAIcIiVCyr7YfuzZdIumx3+kr3RWqJAvDzyLMOz01LMZQLsmvG45UE
	9qsOtwcfqwGnnf/RqhQceJvHHDr+jrkY56urixcXLFICdBf4QAniD84/+Xy9GQAEGq+UHv6mRA0
	ffOW5G5Zwzq/800PEcQnD8JXIEJZy8qCRAleHhkrkPz2sHiyJMFP+CutuCfTJHUoduI8QJt0DwG
	H7ro47CghAFuDiqzFAVhQ/7y8EmUNHZjxyjWBUvZ/w
X-Received: by 2002:a05:6402:c54b:b0:6c5:4786:5794 with SMTP id
 4fb4d7f45d1cf-6d2fef25aaemr2348990a12.11.1798035225949; Wed, 23 Dec 2026
 06:13:45 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261220-kbug-l3346-v1-1-fc81d0684e8c@gmail.com>
In-Reply-To: <20261220-kbug-l3346-v1-1-fc81d0684e8c@gmail.com>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:13:34 +0100
X-Gm-Features: Aa3M54odzDwFigq9kIDXh4YOZYXtnn_sGatE1CER6V8NES-Mp5CWurKt1pYCnWI
Message-ID: <CADGDV=X6K5v17BwZ3BFJA-Nmif406bnFCEFyMJQchRq6M24=NQ@mail.gmail.com>
Subject: Re: [PATCH] drbd: Free unused csums/verify tfm in drbd_adm_net_opts()
To: zzjas98@gmail.com
Cc: lars.ellenberg@linbit.com, christoph.boehmwalder@linbit.com, 
	axboe@kernel.dk, drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zijie,

Applied to the out-of-tree module, thanks. It is commit 4f43aa8d6405 on
drbd-9.2 and will reach master with the next merge from there. It will be
part of 9.2.22 and 9.3.6.

https://github.com/LINBIT/drbd/commit/4f43aa8d6405

Best regards,
Philipp


On Sun, Dec 20, 2026 at 11:37=E2=80=AFPM Zijie Zhao via B4 Relay
<devnull+zzjas98.gmail.com@kernel.org> wrote:
>
> From: Zijie Zhao <zzjas98@gmail.com>
>
> A net-options update can allocate a new csums or verify transform that
> it then does not install because a resync or online verify is running.
> The success path does not free that transform, so it is leaked. Free it.
>
> Found by a static analysis tool.
>
> Fixes: 0fd0ea064c30 ("drbd: Consider all crypto options in connect and in=
 net-options")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=3D1):
>   drivers/block/drbd/drbd_nl.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/block/drbd/drbd_nl.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index a1db06d6e0b9..97f9d013fa0f 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4632,6 +4632,9 @@ int drbd_adm_net_opts(struct drbd_adm_ctx *adm_ctx)
>                 connection->verify_tfm =3D crypto.verify_tfm;
>                 crypto.verify_tfm =3D NULL;
>         }
> +       /* Not installed while a resync or online verify is running */
> +       crypto_free_shash(crypto.csums_tfm);
> +       crypto_free_shash(crypto.verify_tfm);
>
>         crypto_free_shash(connection->integrity_tfm);
>         connection->integrity_tfm =3D crypto.integrity_tfm;
>
> ---
> base-commit: 28528f9c58dca69b99afa308e9e0f5b64693d7a2
> change-id: 20261220-kbug-l3346-8aab558fff72
>
> Best regards,
> --
> Zijie Zhao <zzjas98@gmail.com>
>
>
