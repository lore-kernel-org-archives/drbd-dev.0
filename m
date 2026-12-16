Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797401230;
	b=sJYqUFYdV9h04cWMbEoNdTx5MWMz+NHpiz/f1XuQX0sKU2Ix6Y4MoIWqTj3m+7/X/HmB
	 6r3w06Lm8w0vdPwjPdY2JTJNtgpE0Td7IAkZXGSQXUFZZiNuJn6AvEG3EEi6QrwoZJ+pq
	 6jklgjQMAUPBp28fSXWlHjoD24VU9EDsay8Bqdid5Y8NP7xKwMrVF8uMQV/E5KHbVDWsC
	 j/ofMkxAtqNSsJ38S63dwS24KGuP2S9Bda1vZrMylkyhNsjhgHv8VjdfL1BFPQb0dVamM
	 rL0cbNNUvqxXVr3wpfqRFOEBjsKA2IUYAit/fliQTJ6GZK1UlPnpKOMNC2NhsYrRGcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401230;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ekV+ovs1eXI5XlK3jn/ePRFPz0Llo1UFtldTSXUAQXU=;
	b=ClqAJRphfEUsHDVqrz30GP20IdQa1LMfPMpc4wH1vHbiUMHVYwZhxUDJagygTJMbXG+T
	 H1bL8P2N0FdC0OWeExCbRPUartpKEBRNRv5DJBELqp7Hy6lO4Cy5jvgJOLFyJJO89V9y8
	 g8lkWemwcgU//fR82Q1DwInAdw4jXHMlLQDa4W+lN+0nqrquVYD1HFfALFl0fymLjy4jX
	 PpJlX1lQF8ecfrXbtjwJS/+KPwPSXMFIeeCkjEiN2ivrihnJEf8/+LMBLhKQu+1VH7EdO
	 TnPZMSQK/T0oCP/ol9xE7ilnEau2KsMrL8gs1a8uN9vNPzroFKHg9U8z79Dr2DCqgtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=QAUBVhrU;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=vQKf++IC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387FB606A31F
	for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 06:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=QAUBVhrU;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=vQKf++IC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797401229; x=1828937229;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ARNXRj/gQgTaA6U1c6zeAmcQR0mZrk/2WMMN2fINZ04=;
  b=QAUBVhrUZtODGRhO78z+/5jSD4yZd8cmYbP0LCPxMrh4Gx0jwTDtS84x
   1FG01Wy4SwaSQHQB63t4gdZ6zzM27UsD48dIOc4yoX2FII3b/j6As6u7W
   MwomVL4JhEbVY30h8ezUuvzCU+ePSYhcwgqyqs9IUYdYbQTA1b7VBkmNb
   YMi1MT5V7nIm+h243K+74bOq3tegmEH+8CoP6y2taiw2AcvZBSxgilhhq
   iUHg5/id9dtpWIS7HfJLZBnd/fUXVI/39/ZRq8oBNpS4/XfTfH0Tedh28
   dy7l/h98w3JeEu8uS8jLGwr5qLcBHb2f5MFndy7C0TQG198WEAeDWOu8Q
   A==;
X-CSE-ConnectionGUID: Sz0guW6AS+yF+hPVGHH1Bw==
X-CSE-MsgGUID: 7csqMDYeSa+Uf+mlUUkLUw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794844800"; 
   d="scan'208";a="159215900"
Received: from mail-westus2azon11010002.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.2])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 14:07:08 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ibIUwdnJZHX7kp/EmGdhYzkvgo/jxtTDkLN3zXh0LCZbNAxjLf9pzcEhGh/H8oLZ0z75TPP+fwi8nrjjC0Vg44PO6OZUgxBxViWFsYqZuxwuIruUR/xPJ/Ef9p70NIk3nHF/LmmaqMMjlC+YMKWgtg6tUjbVsRrva7X5x+TUm/8bcX2Fc/qd/kFAPCvdzntwqder3gNnnfR8fcPgmYhQnDnDsw8dNoaVUJSqt9rgRuTaDZhq5og+w4a/Z/+J+NCOGWQkoMlFJKhrAU4CYV0TAJuBwTnP+OSH21gMRZuRqAOovIrrrbHJsXJY7WvbVWBNZPsTTu/e3YeeD6tSC9VZ/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ekV+ovs1eXI5XlK3jn/ePRFPz0Llo1UFtldTSXUAQXU=;
 b=at2us/BXTy17dyNGnKZdolxFNbMnpM3Fn1Ig7K0HiHQERIn/M/IFJgMnDFyKkRUR7L5auHSfqr6dxlaeS44Mdlngao8/ctcMALhz6I+HOiCFqkQ4xYoPPRBCPe/XcdBRFTdMQfOoBL270onMCmxhS40oGMQzYzhWrU2dT4roteUoOYqxCXj2YyRzff/xmDK0yqQT3OGNl/okZc4svzWwZuQ4BfAITGszXODLUyeNb7EAwKkUlnh026hbhmooD5ZdKe/QXe6ZtDe15bFfkLw7LGkJPVyFwIrwZwyWnBe7ytmVILG8OIBlfTszW/iqChRLVUEPdNfeLnSPRZKfPvuIcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ekV+ovs1eXI5XlK3jn/ePRFPz0Llo1UFtldTSXUAQXU=;
 b=vQKf++IC88lUDFY8HJE7pZlbpZ8PNsN2ajEh3ZGYqK2vpdZIcAt6t5CsG9YD0zm2qPayVCfcKiHlgbEBXWmwBkh5qf5g50udlVunhQe1Hs6KnsSwHUgl/0MbUBfk3bqO1TmVMKHUq6FRpricGDrkGKMfE9ToRpNGeQfY8I9kY20=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by CO6PR04MB7842.namprd04.prod.outlook.com
 (2603:10b6:5:354::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 06:07:06 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 06:07:06 +0000
Date: Wed, 16 Dec 2026 15:06:59 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: yy d <dangyuyan0427@gmail.com>
Cc: christoph.boehmwalder@linbit.com, philipp.reisner@linbit.com, 
	lars.ellenberg@linbit.com, axboe@kernel.dk, drbd-dev@lists.linux.dev, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH next] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
Message-ID: <ayIplXE3TicG8ij6@shinmob>
References: <CADCevRaGbVn6W6vqJAyKxzOa9mFUw73bVSSYV7vkYwnb4dEr2Q@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADCevRaGbVn6W6vqJAyKxzOa9mFUw73bVSSYV7vkYwnb4dEr2Q@mail.gmail.com>
X-ClientProxiedBy: TY4P286CA0032.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b2::10) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|CO6PR04MB7842:EE_
X-MS-Office365-Filtering-Correlation-Id: 618afea2-3a62-496f-8d3f-08df5b3acfa7
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|22082099003|18002099003|10067099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	k/+qLmVu9mZndQEebvH6ERzkcfwFVjVp8fZfUSRuoByQG3nKdQCXZKuQkc1eRA2gTgvTwKz+HMyCJLpy21MYXz8DdGVTlDCHI4hecRprD9vjYAkkZllMyJ0b9ZKwDfJ/wLasqqkHT17gS0EsB/Oi7+gyYwr9jS9zmsjpzu4HkhxWsqpOPY068ixSEj4J6ZJDQ/sg36lB3lo3efNDx9zBGJLcI2ogVy5+4GKdR9W2gZ6kFf6vX09gULNzDRFCABMzLPGPNUOgPVGkpib0sLBdeUkcRIXAHKfon5ZIexFJhM7shb2kpaOdgJ/pnLne7Rinrw3/1VCxsThUeoh5W0USBDJkjduyWKKnW1TZYJtUNbTcHWo1mjhMrrv6+eiY0Qvv2toHxWqTVQB9DzadR6fWQ3rsbjnkemMBIKdbjWOGX1FzltXvVdZ6dYKgdQschyyChZ2mlZygCzsJ1gaZcFcag9EskLoa3G1B5RCjbkczyBeZhqo+P8y2hHWQa8M3YJzfTDMZ18BaKiXbnWgGlhfo1ggybJIZO8xexdV1RqBZmcaXG7u9SRKexLLWy30UPha3m1yTjJHouZHAjUkkCCujpEPZkiUHZsxe7GfsCijqu+37HzkHIhPwcV3DB6APl3sp8ZkuS+2PXx/Gg48/f1QCWAslLzrhVONz/ymTBf3lvLQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BUNrjxE+FW0taKUlZrrS33ZHyRqte0NxI2BVUkk2x537HP9edlh/zTwElYE2?=
 =?us-ascii?Q?lDVYmWcKkKMnDfcck72LViFGK+qSYXfxhJ4X/JJZSgK2hjppv6RUurB5bxtj?=
 =?us-ascii?Q?bBNDy7QkALzt+GlwdQQCJX46iXz65EhMDxMaG5VIetsu9Lgc4Km0TPg73m3y?=
 =?us-ascii?Q?RLw0BwDRXGqOOKddanqt+lqQQbP9L3i1VjArpAMrBeVNddWEYdAxumcFoCca?=
 =?us-ascii?Q?0wWL3TNo5H8HWeHA0VIwj+he0WWsQA9ao05sRv9gG3BVTnwdJ7DjXbwa3Q5n?=
 =?us-ascii?Q?nRRGDFfWU9+Om43CDABg8N1Es3TbdESqxoxmo6yJq5L5Di+dcMPCGLIkPgNO?=
 =?us-ascii?Q?Gy8/pxCegoW2BzmiAXhizQcnAeyHtflOgq+als/LOEyDyyIFcjiXZ7spZJwV?=
 =?us-ascii?Q?nYYc5CA19j+L3pwuuKswEPbCQ4G9IAratFrUmKh72UHFANC1sFD6hLx4zoIz?=
 =?us-ascii?Q?35YvuHWeYINo+WRN2aIE9V+sg9PNIJTr39sGOgdUD5vcktjHahq1IHKCpmG3?=
 =?us-ascii?Q?3PE1FZD/huH9N76/beNoAwfa5ZsJuALywtSDVYmR7VEMikae+suMFTZJYOWY?=
 =?us-ascii?Q?k+HnT7GiZiBZY+WVCXSzfH2v85PpS+eXAudQF80GSa9jj+zy86T6rKO95FZu?=
 =?us-ascii?Q?YmTahAe/6wfg8eppTPh8THxe9pI53qzwKiNJzPB5xQfBTQEAAqVKXEzindaT?=
 =?us-ascii?Q?MknUD1HJ9bWq+Isj6sGHj47p4AH4HIRNPfP11rYJFsLoBZr3O2IVx5BnCexZ?=
 =?us-ascii?Q?tWREvS7pPpHuwgITGCgUiYjvAmICH3VfzlOIOMXlMCX+fXly5GjvRPKcjkGx?=
 =?us-ascii?Q?ddsZDovCXbjr2DIw9cQI7942dNxaUgqgsDC7Jl6MmLQzDL9CyQZRfPMawLFH?=
 =?us-ascii?Q?Z51tpLrJ49Njtx8GYvkT7xNBMLbOon7bo1FMdGCsNKyuBmIjk9y369GSEolP?=
 =?us-ascii?Q?lN7S2MjyPioivLH7wQHtBpSTaZq48uShF7GAiJfcOm/jpLdd6DkUNIoq+PWp?=
 =?us-ascii?Q?8NbiInj7LwTGmMhIVRp5ZBZ6GT2Al6KjEBlXlaAzSSeiU6qsV7rUAmyceRlA?=
 =?us-ascii?Q?Toqh9zmzo1CR5vv4VJ4+HI2GA0RtplgWe6UtoDrCjfrLW7EmdAzt2Fn8pBg8?=
 =?us-ascii?Q?mB4ovz5kSisuoz6yrhVMVBhwkAGgBK9HgEF3UUtrb0LE6S0iPTDofiBzgq3Z?=
 =?us-ascii?Q?MnyUt1ilGAWjsCMkLHLs4/c8gRch6oSFoHDmd+LaG3xdYBORU2ZlPPXUtbEe?=
 =?us-ascii?Q?RvRD2ZL4H6dZ20gn/Jne/rrhse7xmXgQUmxu6kE14UVAr2dNEcw/q7opGzRX?=
 =?us-ascii?Q?Th6u8X4UZLLwaD1IFwkXcY+QrjMRJ5RStPtGE/BtVMv/7/Uhbo+5OZiSUTWM?=
 =?us-ascii?Q?5hmf+V4VZAoz3CGI3QtA1nDNztSMrtqd673eLljfRDNPpYccdljHPQD91iaR?=
 =?us-ascii?Q?TS0tH36irAL/Af9veHQ91D1OogsLscRKC4nN3gt4jIm2WVRmuON55oLKifbb?=
 =?us-ascii?Q?HQG0vxPGmgDHS8P8K0Z6gchNiKFJIpleyeaXu+oGu4sEQtpFEC+TMZy0BtpY?=
 =?us-ascii?Q?ksgfa3xOU4aR9L6Rnjfm9ri/qihGTIPL/0RNOy2CZEbCwRTbZ0FVBuG7h8x7?=
 =?us-ascii?Q?zr/KKL/ZDvPObGedxQP+jD8Q5jwHcbwQIx8v4MDncaNrYRCF8tIyRANUT93V?=
 =?us-ascii?Q?OSeC5yo1VwPaGi2DMEP7tn0/JgAb6G9M1wqI3E6AcGGHO62Fn2jzIgAhMtcv?=
 =?us-ascii?Q?0lmvMIEV3k/wnpsKFFsCFJkNMS8SwW8=3D?=
X-Exchange-RoutingPolicyChecked:
	KAa6/tj7mV0ET76pMs6GfG8CxXI2gqddIjMzSb20d5/qRfSZgF+oLILl9Z6nKU6qSMixwIIhCHThU7z9Xdyf3lpUGJPHTEcH1yFDCEisZ5uvwkdXAzdwBuziiANaglbf6M2dmeD9vgi1jG5gdUXyshG9zPvYsp6SS1EssANDu7KAA6QZxzyATaaIcGNSVQGgYgk4A9t2CRkHhw9+iJxFrBv/8wZFNiuA7LZ8kLjH6r4gOvB5c1jCBK3Db56+rFtA2WcRB5MJFXcQXH/tFM60z/dzqQjjWrphqNWUd07B6G0hkEt6gbwQwTn6vUHsQrgX53/UnKiQx7shWor9yWwiBg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nHK16O7oXTA4t3Y2xxiex1Y3atnHkGjn6OKJLzdY89rEyTxPLkr9ZGik5++P+aJqI1qe8hxrRxL4Lc5l7RzN+Kgo0n011gkyiR5EmCT+oRev1S/IQ9SO8hSwHNvkQR9wz3rP/hqh0E2feEjKzV5LuVZf3kGw172cHu+xt24dRVlk93C7r6YpJ4kYZEoJBMzcxabWW503XOKQGGVFEwROPKl5fjzWq3IoXQbKaNc/zBXSU5EdrAvpUd4ywxc8ETuz4s0bIMcogJS865+CKR0RkxeqoUooayyUqT4Vo5+AiCzx0FmSPbbnrm6miQfkfWQ8dLpN2n1WEabpg7ktDXGZyw/pVwlfn4dfyj4psJhi1UriIvT+UcZYZ9jjsuCtD7GeRB0Rk01kLCSUMlSDWCtTxTmDn6Y+xAoSsRuqnfJuroJcR6rWtTs7uN/akdO/2EUlLKfG7kM9umWqoBk8sny/J1+Pl1L6fAGuDJVNUs18RmLVzLFyhgnNcZtMhmT971HNDH2QvWPpKCeYIDL8qv88qEVTuph9mZ1ALrRdydvXzCqRMtUXvZJohTIboODvvm+m+kSrRJ/73rL4vIzkX2I2sJEcEMGQsdyMIsStAWfTpJ6ZojpQckUjFEiFCZmBf0CO
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 618afea2-3a62-496f-8d3f-08df5b3acfa7
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:07:06.1019
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QcbBa7CsSKyzTI7SIk0GgeJdM6nDNvGG+0fKYgUpwTuY7NpZrD8+4YiWNlEcfxsoWanYXVP4/MNsr6lY8JcLQ2/2Mh31w3YdHfma+MbOvk4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR04MB7842

On Dec 16, 2026 / 11:58, yy d wrote:
[...]
> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
> index e5fb543c3..090ef0148 100644
> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct
> drbd_adm_ctx *adm_ctx, unsigned int
> 
>   idr_remove(&connection->peer_devices, device->vnr);
>   list_del(&peer_device->peer_devices);
> - kfree(peer_device);
> + free_peer_device(peer_device);
>   kref_put(&connection->kref, drbd_destroy_connection);
>   }
>   idr_remove(&resource->devices, vnr);

FYI, This patch did not apply cleanly to the block/for-next branch, and
failed in the CI process. The indentation looks broken.
