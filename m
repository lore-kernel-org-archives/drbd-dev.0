Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.125
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798011113;
	b=nfbl5H62pqe+qLJh1sDnXZO3yyLXx/kREQ4SR0WF78iDy6R7urTC6pOQRxvyY3OCx5gF
	 mx6GR8kW41ofxsZnE4bALBUKc9i6OYh0ZKpqEbj0e2Nc37ajhz4N3/XWY80jF//W28Ojf
	 GsbLNTbNb5eWsI/MHwEalsDVNpYvUEiNnJmcsdlJW62GXj5R6zvILHXqRLtGAB+Cvmyh5
	 X0OoVfn2/3XyPbrK9RDbHzEd3Yl551wFenSuNjCG6kZT7unRnpG07J0iHhzn4JLYuf+/o
	 mzE1j0iISFmjY8Z5QeO5mAzBELG3uRPgDFlbd/JB8dZGJYgPTUX1LW0DDhmEitbfJlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011113;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jGvo0BEDZh/k1MoGmBa7nyYFKPeauon1UPa03qtUoC4=;
	b=WAVJ8lwyTioD5iNksWkfkptwp9cPo56OLX7yJXXFKiPNPg9SGbc+4eZbXHBGRbHvwfH5
	 5T/X++GzNf45UYMucaX+NDS9re6zkaEur4g8fvnaCYZGyb/aTnK3pUzxya/P23BVHvgD2
	 729zhk45Gjq2Ab4VFsp+3OcJLTVFSVmNJNStMH+xf902+iuhHnTOQmtJCmVzHISXdeFns
	 vHIJTYXwSeJSJ/VAOtdVolLH0nRDhYiUO8GeJ2+aheh1CdV6lVrlafAw7gnmxRdF04UVb
	 SzmTCdTpNJjduGj0jg5RIcAZdykIYMyLDsAxxj1eKqSYKv2MftF18wXhu6CEVg0bctw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=navinspire.com;
	spf=pass smtp.mailfrom=navinspire.com;
	dkim=pass header.d=navinspire.com header.i=@navinspire.com header.a=rsa-sha256 header.s=selector1 header.b=OxLhW8rg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.125
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022125.outbound.protection.outlook.com [52.101.66.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E95606A31A
	for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 07:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=navinspire.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=navinspire.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=navinspire.com header.i=@navinspire.com header.a=rsa-sha256 header.s=selector1 header.b=OxLhW8rg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gG5a/gimCJX/m2kvdwF7jI0pBNUbgsrWull3WEuZebuWheSk4HE5GofED3pWvKnvc4eRPvGuolMTrT8gem5oJZRq8b14sr+9aX68XVi45bwVD1CJN8E5d3VplN/XFij1jVrheeqZurlGh4uBCb9zufkiujLEp4ywOwIk1khIkJ4khNrZVEAX80WGYTU0eg/4LDCTCAs2goAH4UIHhD3aFAgNB6H7i2mtK3Na+TXXAebUwfXdjZTrKGtB1+ns5Pj6lcHGl9OLu6zQC6dI0zoe4jQ0TbUxTuvWbTgnKmdw6tCqRcmBMyVdYmRR3r9L3aimjIj0ps4oQMgQsgAcnUNZww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jGvo0BEDZh/k1MoGmBa7nyYFKPeauon1UPa03qtUoC4=;
 b=Om9htAlU9GUeyo7ceec8APy/JLCUicsngY610zmNddCrWNA7oIZpNUuDlSsOYIVRAVJUQSRHgmIxcSTQrIO+fJ3j09RZsDQ8wK6uUxMlyt/viqAPNVLEFQWmFtLn2Sp0fSGrrl7s5bKMhIKJnlAHs0Ktetw/g7STEwWzbgOeeVbfzpGXYIYQaqRg5FU4BkXGLp4wfOXxbBuO7aTJyWx4FmvzCfzNlFwxge2wh59VY15Q16rpbRSvISaAs8Me7YlmOf8H5J65NUgsUrYkMrpFojK8Khbw49pBQrgHujfNLhafCpj3kHcG9F5ak85nlGYEuLkywaX+qQLMbwIZZ6wTbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=navinspire.com; dmarc=pass action=none
 header.from=navinspire.com; dkim=pass header.d=navinspire.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=navinspire.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jGvo0BEDZh/k1MoGmBa7nyYFKPeauon1UPa03qtUoC4=;
 b=OxLhW8rg+eiSXqzdyiGTollRdkbXJm5REjgcvEErtmGqwZdRVHOh+C4hrnDkoyXBCQYYVZW0iyLkPNX7LCnUmTU7eBOzU/HRikjRf4xrQx3pkCQlN26qOyy7kgRWe2uU9VZ1fx3nq6iOphP6rEOL5W0mAeV3mn36OphgQt3l9RrTruq1GyMEKSiMNWAmZRT6V1u38CtkcnjtA//rKKtifmXMxnXal8x58HiRVqoqwl4tz9jf2E4uF6JoKCKbHIIrnS9aB1HxmJxDSIHMD2p2CHVZSsK4+L8MQNeiwO+DdczQEhYMP7Y9ZJKWQDf6hUPXcGMPf1haDgMRPxhPXmpZgg==
Received: from AM6PR08MB4519.eurprd08.prod.outlook.com (2603:10a6:20b:74::10)
 by AMDPR08MB11555.eurprd08.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 07:31:50 +0000
Received: from AM6PR08MB4519.eurprd08.prod.outlook.com
 ([fe80::c8b:4a79:ab83:d625]) by AM6PR08MB4519.eurprd08.prod.outlook.com
 ([fe80::c8b:4a79:ab83:d625%2]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:31:50 +0000
From: Anis FATHALLAH <anis.fathallah@navinspire.com>
To: "drbd-dev@lists.linux.dev" <drbd-dev@lists.linux.dev>
Subject: [PATCH] drbd: fail I/O waiting for admission when the minor is
 deleted
Thread-Topic: [PATCH] drbd: fail I/O waiting for admission when the minor is
 deleted
Thread-Index: AQHdkq+sbn1heFFwYUOPhf3tZHRhbw==
Date: Wed, 23 Dec 2026 07:31:49 +0000
Message-ID: <20261223073149.3632450-1-anis.fathallah@navinspire.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=navinspire.com;
x-ms-traffictypediagnostic: AM6PR08MB4519:EE_|AMDPR08MB11555:EE_
x-ms-publictraffictype: Email
client-request-id: 96b3d4d7-790d-4396-b70c-8d9fc00e8d76
request-id: e0884baa-8e2a-4040-a39c-08df60c6cedf
x-ms-office365-filtering-correlation-id: e0884baa-8e2a-4040-a39c-08df60c6cedf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|10067099003|38070700021|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|56012099006;
x-microsoft-antispam-message-info:
 vjq57Vw2MBaWvN9woz338MUCtj0KN3GI+QghV8HY+CRpeQPdg4Oj/WGgBY/XBK1QuCZKKbO6MH58FUC8jEFYsetbfX5MJqCx8Cp9/QKpPEue1rXkW3ryR2yYBcyZ7djfgQuM1KR+WN3Qac55IosIy9laDdjtyXyYlwQZ0FstBbuTj6so8hMhq339fqmdV/Y+Qcj+9WjOZUVh8vX6myljDBI0+rxLqDLSoQzS79jPQMNw/VxsCcvES51nvQzKjMLo2kHDsBo4kGFtJvH2oUoqr70YA5KLSrsTgY07tkIPd7j4Hz6t6dbL0PAqWzPKDgBZdpXvRIXNXV4ltFATf7mxOrQlk66kRRuWSiQvGn7o+WUovgtupKEvXE1SIlxT9wIxyMUt648sVRbj8sLxhBn0rZp55pozDn/giU/vvrgdVp3slOUIE6z9OeKqb095FC/WYVlxsAjw1anEai72kk11g8DCVRbir9E0WeYb/Xx4+IK6gHdmpYyLBvpsKfNTYLitBUGawO8ADHEtJBiSoUUNMlaibY+n0QpibT4krvzeJkPBBpsBUtB2I8dl4nQHe7BIGpXE2aUo70lfD+D0YxPsUOgIyeAK8mFYge5yANyonNU1o69OZL0eDxIMtI9h2jeTzkuYq9C9gFFlRnfkgD6t0uOftZwvebhmVchRAueBAFrVjAChQVS04Wql+uzPWuoDzOduIYLb+0/PrWD4UaiIhsYcnPWITDKoZzwh/OBoZ30=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(10067099003)(38070700021)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?gA3CJQ4aWT2H8SsreIz9SY+mFCmDWGGTmjTKvS9gWS1hHQIv4i+WPPtABc?=
 =?iso-8859-1?Q?2URaSTS5Llg+bDxZeKlpJfss6s75j/HqFS3VkunZ5PSFuLeyN1bZfpPuEn?=
 =?iso-8859-1?Q?nk0GpMt/JAlHR89ROg6nFeVsRGAx87ZinN1Weq6QgJWJ4qtoBtxaJPVuzp?=
 =?iso-8859-1?Q?q+STDv5SPTYW6I6MvwHU9fkhZYjr20AJSTEgWt/gaJbeCwSSU+eXFhjnCK?=
 =?iso-8859-1?Q?yG31bI1ZNiZKSx/KkH5qz7ejar7B8evJGMQX70kVNHKbxWFbTrnf7nk8vl?=
 =?iso-8859-1?Q?k+iJSgnPQLO7Aa+N43ssk+d/lKzFkFbvDAZx+KJmZzi+Id96qe9rp64hI2?=
 =?iso-8859-1?Q?qBAjT4dxDrOMenWz7dZn18OuptubJ0fIKn8G3srxU4SN2QzMDsHFXFydLV?=
 =?iso-8859-1?Q?YpbkdMScniuUlzZJjVEQD/9SnonGZd9S4V7Gt+olJTHmtz2uB8cyp2h/fN?=
 =?iso-8859-1?Q?fQ7KAGink4wkN4i9Zv9e5NgKFUxcooVFLocZmRd4nkZeLjDQO6OrtXPiGi?=
 =?iso-8859-1?Q?b6jP2Fs1cJMrgu8blkvw46SZCUZyrtiB6bvdg/gOdxO0FlrwKRwZadXh+C?=
 =?iso-8859-1?Q?/WN7df428hONXk7IW6KrLIg5LkuAAREllpI/N3mcwiNNpSNRSLVHUygCDa?=
 =?iso-8859-1?Q?iSFL7OqDyJAIxq1NMcwKHPjqaITuP8sZ6PMoJN+t+VgPCzNwfhUV7ePxs7?=
 =?iso-8859-1?Q?+tP1pfvovq5dGRAqrVnrqZ8k5AQzORHTBNiDVZkt/3C8rOqMaYpckq1tWh?=
 =?iso-8859-1?Q?0Tvt4EPDh1O90AmJ+o2yybU4zukj08sS27fENyA+B3ROo9MRyuWdQWO0yG?=
 =?iso-8859-1?Q?dg0tCDkmMz+puNf9AAfDcvopjfVWw2ghPeTu0Cd8L77M3W3FLH/J8V3XqZ?=
 =?iso-8859-1?Q?p168R1BCrBYNIHfx9sfHnYewGMwVt6xHLNG7yJWOq6U0r+88mBiK6cDNbO?=
 =?iso-8859-1?Q?75S1WllIceJ7UVVoU3nio/8cMkNUdjv6Dmx1ZgClfuozZXpQIFwfmW0/mz?=
 =?iso-8859-1?Q?OOz+oku4w8V2IIVa2ltPtlRM+EIcnbOqQV487aSQx2oVCfySGm6CobSXAN?=
 =?iso-8859-1?Q?00YHFNDGurbxA6g+YKxm78UTRZgRT+wm8KzQW02tJZbjneZSGK3uIYW1wv?=
 =?iso-8859-1?Q?qqNHPOyp+KNX/mVs88o8bD1OH9jZg0EJf9KwL+nmrfXThKarnEn0Glz7uF?=
 =?iso-8859-1?Q?C1KAHHZPJRK7Tnx9zRskbnMwqoiIxY6mZ5k521rxt7TQ27q0lIx9WrHQhQ?=
 =?iso-8859-1?Q?cuUeLIE8MOs+AADf1xxcI+3fkN/DyMDGaDy/+/JYBh9RJgXrOuEo5baS5X?=
 =?iso-8859-1?Q?FL7YE7PJLZC3tepbdCeGg8bJSvMX8L+mOXzMJcWGSNbvGmKri2rFGWB2tN?=
 =?iso-8859-1?Q?EHhDu9zXhWa/gY1xdX+V1wy+WLx/QprrzdbMH8w6rb8r0JNRV6THTBppVz?=
 =?iso-8859-1?Q?OPhalrEwt5pygK4HNfeaEpw8Qga6xDeGFlBAAX728y91NocprwYawif/dl?=
 =?iso-8859-1?Q?2LN/kaIsZuVmDW9PXzOW9blOmPq5dQ2xZGzM3iW1T9X3lQl3A9j0keQSzM?=
 =?iso-8859-1?Q?WviaaY8icZt//OlGAs4hR0OGPzFkQgLbHVPAaZ508dwZ9gxFPmA4f3DWN2?=
 =?iso-8859-1?Q?uCh5bQKPWzWjSI9e1CLnruuv6YKp113oR7QU7LoNt8eyTnbQogROOHk6OZ?=
 =?iso-8859-1?Q?EOUWCcRK3mW5xJ3gZ4wv/zfMbUlyu9ElF0dWHSuRgdbHYV3y7gyXaCpIzt?=
 =?iso-8859-1?Q?9p6LIN9aFgaBa6eHac3D8UC53SgBWqqbmvjahj93Nc7RHumyoEggsKlKse?=
 =?iso-8859-1?Q?XzhV6neyYN8E2zXN6Tk6CNax+VJ4fxY=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: navinspire.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM6PR08MB4519.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0884baa-8e2a-4040-a39c-08df60c6cedf
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 07:31:49.9900
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 00108a71-0eb2-4529-b558-4dacf53ada47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NieFkSs4FbUJd5QtjaOLngSyTQydXCP5zjJ0yZyjSTU12YPubc61V4GGmzPfpbGlLx0rPF0eUlzjDnd0aL8grMUijAv07qqma/e4MOw6SN4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR08MB11555

A bio submitted while I/O is suspended waits in inc_ap_bio(). If the=0A=
resource is then taken down, adm_del_minor() ends up in del_gendisk(),=0A=
which waits for that bio. The device has already been removed from the=0A=
lookup tables, so no later state change or command resumes its I/O, and=0A=
both tasks stay in uninterruptible sleep until reboot.=0A=
=0A=
Let the wait in inc_ap_bio() also end once the device is marked=0A=
UNREGISTERED, and complete the bio with an I/O error in that case.=0A=
=0A=
Signed-off-by: Anis FATHALLAH <anis.fathallah@navinspire.com>=0A=
---=0A=
Issue, with reproduction script and stacks:=0A=
https://github.com/LINBIT/drbd/issues/178=0A=
Same patch as a pull request: https://github.com/LINBIT/drbd/pull/179=0A=
=0A=
We hit this once in production on 9.3.4. It reproduces in a VM on 9.3.4,=0A=
9.3.5 and master (05370155ef6d). With the patch on master, down completed=
=0A=
in 20 of 20 runs and the blocked reads got EIO. Blocked writes behave the=
=0A=
same with and without the patch.=0A=
=0A=
Is failing the bio acceptable here, or should down refuse while the=0A=
device is open and I/O is suspended?=0A=
=0A=
Prepared with AI assistance; the results come from actual runs.=0A=
=0A=
 drbd/drbd_nl.c  |  3 +++=0A=
 drbd/drbd_req.c | 18 +++++++++++++++---=0A=
 2 files changed, 18 insertions(+), 3 deletions(-)=0A=
=0A=
diff --git a/drbd/drbd_nl.c b/drbd/drbd_nl.c=0A=
index 4c2b992..19c5bd6 100644=0A=
--- a/drbd/drbd_nl.c=0A=
+++ b/drbd/drbd_nl.c=0A=
@@ -8307,6 +8307,9 @@ static enum drbd_ret_code adm_del_minor(struct drbd_d=
evice *device)=0A=
 	if (ret !=3D NO_ERROR)=0A=
 		return ret;=0A=
 =0A=
+	/* Fail bios waiting in inc_ap_bio(), del_gendisk() would wait for them. =
*/=0A=
+	wake_up(&device->misc_wait);=0A=
+=0A=
 	for_each_peer_device_ref(peer_device, im, device) {=0A=
 		enum drbd_state_rv rv;=0A=
 =0A=
diff --git a/drbd/drbd_req.c b/drbd/drbd_req.c=0A=
index ee031d3..7644b99 100644=0A=
--- a/drbd/drbd_req.c=0A=
+++ b/drbd/drbd_req.c=0A=
@@ -2525,8 +2525,13 @@ static bool inc_ap_bio_cond(struct drbd_device *devi=
ce, int rw)=0A=
 	return true;=0A=
 }=0A=
 =0A=
-static void inc_ap_bio(struct drbd_device *device, int rw)=0A=
+/* Returns false if the device is being deleted: del_gendisk() waits for t=
his=0A=
+ * bio, and no later state change can reach the device to resume I/O.=0A=
+ */=0A=
+static bool inc_ap_bio(struct drbd_device *device, int rw)=0A=
 {=0A=
+	bool admitted =3D false;=0A=
+=0A=
 	/* we wait here=0A=
 	 *    as long as the device is suspended=0A=
 	 *    until the bitmap is no longer on the fly during connection=0A=
@@ -2535,7 +2540,10 @@ static void inc_ap_bio(struct drbd_device *device, i=
nt rw)=0A=
 	 * to avoid races with the reconnect code,=0A=
 	 * we need to atomic_inc within the spinlock. */=0A=
 =0A=
-	wait_event(device->misc_wait, inc_ap_bio_cond(device, rw));=0A=
+	wait_event(device->misc_wait,=0A=
+		   (admitted =3D inc_ap_bio_cond(device, rw)) ||=0A=
+		   test_bit(UNREGISTERED, &device->flags));=0A=
+	return admitted;=0A=
 }=0A=
 =0A=
 void __drbd_make_request(struct drbd_device *device, struct bio *bio,=0A=
@@ -2545,7 +2553,11 @@ void __drbd_make_request(struct drbd_device *device,=
 struct bio *bio,=0A=
 	const int rw =3D bio_data_dir(bio);=0A=
 	struct drbd_request *req;=0A=
 =0A=
-	inc_ap_bio(device, bio_data_dir(bio));=0A=
+	if (!inc_ap_bio(device, rw)) {=0A=
+		bio->bi_status =3D BLK_STS_IOERR;=0A=
+		bio_endio(bio);=0A=
+		return;=0A=
+	}=0A=
 	req =3D drbd_request_prepare(device, bio, start_kt, start_jif);=0A=
 	if (IS_ERR_OR_NULL(req))=0A=
 		return;=0A=
-- =0A=
2.56.1=0A=
=0A=
