Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5913606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=AQA9Xmzy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SZ-00034E-Tb; Wed, 30 Dec 2026 21:00:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SE-0002rb-9D; Wed, 30 Dec 2026 20:59:46 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5SB-00005C-Mt; Wed, 30 Dec 2026 20:59:46 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=axS909SWpNiK7fBSfjkRW+pq1ba8LqVDnOEQ1vSoHmuHKSWM6g6z4elLcA7ObHysktCIZ37HmNx10hDXdra8HND6XahHcg9EdDgxbtMK4Xrer8Po4qvTkHZ+TlYnesqJKb/+DpEi+INRCXzVjFYIPdO2SnWtsCHYU39dqlwIxX5DwArn4g3DWfHPyB9+WOLhoIbjt6Luo4xea/UdeFd1pRWPTBkoDvZ9mZ+eRk+colPB3K/GqqDbnUJ5cUz9Z9YKAQ59XD5fJ/Ir7K6B6Bmv7vGtnShf0FLc1a+dxzLEKw4+zkjiyfGOSj5+4pu36BcZDrps21KDGYMriqDE39An6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=seH5Kkox5p9zrTgzng2Q4gU0LiWB9e82/nxGtD0to0w=;
 b=ss52KG/o0iQbUUQOkeLBc2Px/aDKd2H0KAwgxSV507InpA4k7ZrB9gIlrJRZQZXOwJJOtsS+BZeX/v1to6Y9QhrqvVgHSqJY+LAAZYAeIBu0hDnmg06KK99eeWtcd4QPKnnC35FPsQpIO/EHI/SfCfxSgMX92YoxcieFI4g0yC6bdgdM65P0DQWlvmaaX/yRm1qrlhRMrIVpeidplw+dHyTE26P9mTZqcCphT9DaExT3tAszHZJX4cCfrtp9AamxFOoO4dI3lCt96JDxzWjMcwLRCRpauew+5FflJTQZJfP5ib6l+KiIjaKZ2W28oZbQiTMtFk6GhD2BmyDQAlEJCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=seH5Kkox5p9zrTgzng2Q4gU0LiWB9e82/nxGtD0to0w=;
 b=AQA9XmzyWHt7nnjksnBARPC/vd4hbO7UDw/4BiZqUliExD1sHKsEBd9hWkaaf7DzAD/nNEyJnEG6JKdkkE2oiVCHG+KjLXSAlxpG9sVqx5SQNEt+2IXBA7wnyZkwy2YcsgJlJ1rvfVvnNl3OrWQunISNZ4yO5UFB5yOpQ5orhVuppEhHloWbIDsn1hDEGxTkP/icPM2aTlGve+w1BRR81ys/8km+6P/1CsYLrTXR9k0YEnRd83Ojbcpuu7fzKAtIFLIexoJstFKgQXRnrZIOjUhntuC/0D8h41jKCA3rW2YxYPVPPOnFtsPUFf9gipLEKvgQ8sge0Gu739c+HKAyCw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TYSPR06MB6971.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:38 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:38 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: "junjie.cao@linux.dev" <junjie.cao@linux.dev>, "kraxel@redhat.com"
 <kraxel@redhat.com>, "marcandre.lureau@redhat.com"
 <marcandre.lureau@redhat.com>, "clg@kaod.org" <clg@kaod.org>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>,
 =?iso-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, Tyrone
 Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>, Zhao Liu
 <zhao1.liu@intel.com>, Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>, "Edgar E. Iglesias"
 <edgar.iglesias@gmail.com>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>, "open list:ASPEED BMCs" <qemu-arm@nongnu.org>, "open
 list:X86 Xen CPUs" <xen-devel@lists.xenproject.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v10 18/19] hw/usb/redirect-server: Implement isochronous OUT
 transfers
Thread-Topic: [PATCH v10 18/19] hw/usb/redirect-server: Implement isochronous
 OUT transfers
Thread-Index: AQHdmMqX1fIgSpikM0Sz/+XMx7AifQ==
Date: Thu, 31 Dec 2026 01:59:38 +0000
Message-ID: <20261231015913.1659458-19-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TYSPR06MB6971:EE_
x-ms-publictraffictype: Email
client-request-id: b7aa22fd-ee5a-4cd0-a9ba-32d7e2fbc682
request-id: 4853e0ce-6eec-4e19-936a-08df66e1ba30
x-ms-office365-filtering-correlation-id: 4853e0ce-6eec-4e19-936a-08df66e1ba30
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|261223233116899003|23010399003|1800799024|366016|5023799004|56012099006|3023799007|921020|22082099003|18002099003|261021123027099003|38070700021|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261026135527099003|261021133027099003|261021121427099003|261021135927099003|261021130227099003|261102123227099003|261022105027099003|261009221227099003|261026130827099003|261022113327099003|261009223027099003|261022115727099003|10067099003;
x-microsoft-antispam-message-info: 71Pey5Y7hITvCTSsx4v+gGj3mdXE7uiAhAtsYGSf6hmYsyQ7af/00eLzLH1WJntR0kLYU8RMboYFHr/EFx4ymf5iLo7cksSlWl2C/hc/r2kAgxcNE+1EjSpUrbXiUQ8mGSCJVGtt5Z9u/9PN2xdRpaW8dKQc/Iv5okChhXybx583hBx/qwWQBldhAy/E+vVLIkIWF+UCWZ0xeOClkYm7wqOSGZO5b4htpxPIBqQgZrScdUynnL4fWYA4bpMwJcudOrA76flewZzBXzVsD8b8Ualn/WgDJ8L2pTq2loiNTpscVlS22TpAeDfOPLf9CxSSL3NL/i9C3/S6G5/79uOda2+rc9Joyb2cT8+jWYBtVMj49kmMURO42It1RcOcxTVW+bdpcWb+xInqzV2DUWY1pQ5ORk722HtZWyZSUEh/IZ8Y3ZHDpStdY0/NcEQy1VRbZ34N090ppjENkNFI7C9CECiS3fBkPPqBvWerBZsokHqquiS9naaeAnmqnG65ryN2r0A6Eg9Te9NTQGkyDkP3vT70R6iuCuoKq+kArVzScPXHu47KiIdIOSObm36NL5jCNAj9/2JfYFRfrTvO289tZvwNOpxCnY2cMz2ETgNvHiFOgCrpM8m06a2dP2oWy5KOx42qoNQsRJVa8QN0gRdFrMOKITpiY+n+giWT0qgfZ9O9k0pj1Srgp9MwNoAeuGNwcIiqBjgNp7Pz8e8fumuEIEQf41TwcRw+bUhkZO2wTZ0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(5023799004)(56012099006)(3023799007)(921020)(22082099003)(18002099003)(261021123027099003)(38070700021)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261026135527099003)(261021133027099003)(261021121427099003)(261021135927099003)(261021130227099003)(261102123227099003)(261022105027099003)(261009221227099003)(261026130827099003)(261022113327099003)(261009223027099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?aabxi79DoDy1Wl1RDTVoZDDbAVA3UbkREVSNf8Kv5mhHXOlC5op+fmO+W9?=
 =?iso-8859-1?Q?rtfYRe++li2hFLiruvAITOoV7OR+a7AFiW4pC/jtZjVUrYIOlRuuvmYQ8y?=
 =?iso-8859-1?Q?C650tgKMSYyL7A5S3aMrXUvDu6RdjHyR+wwtrg4uPu4fzH6NsmwNLEnt2B?=
 =?iso-8859-1?Q?zkR9e21qECiDIWU7TePSHVewY1e3yXh/4PIfDbt9DF69CPd7o4d2B63FHy?=
 =?iso-8859-1?Q?Y5zSPWjX8wLtt6so4jOoKfBe/kkAep/c7sPB9F1rMbPH1T8T6/vXAVbknR?=
 =?iso-8859-1?Q?8v8W4EmIBWxMpCYPp1aiEezm9rNwaSwMok67m1PSMWeV4FlJcDqaTssJM/?=
 =?iso-8859-1?Q?i7lIvNJNO4ciPzNcm+1rgfAlMhz39Jg4/unGQ66JHXrc8GVZsKJH6tFYo0?=
 =?iso-8859-1?Q?CEcdv/jRZDHiUUpvZY6Kwn+hoLZdbDLyTzMErXNvYsHxVmGO0Ci6sPFife?=
 =?iso-8859-1?Q?BOOhELqYUSfVDXXFfK6cwOOxyBLzzbvxPAOZvDfbhYtvtNyyFTCj68vmIg?=
 =?iso-8859-1?Q?QwI4mARCnICz59gbn7etWj5tH9cSoWUZFHfS8nXCDPFEBEBFvdTIJWr4s/?=
 =?iso-8859-1?Q?mNltrDekxGuu1CjqawVacS6ExQAD0elL0MZnASRVCDB9mnsRlbI4IpwYZl?=
 =?iso-8859-1?Q?B2xubsllvTyOpCrUpjruslEbK/D5FzTs5byx5I7uOsbd+04+ED4O+jkJaw?=
 =?iso-8859-1?Q?dPp+k9tL3hECgH2Eva0NFgZD5h3+er4/a4H7m7Z6Cfv33ZDU7gsYqWi9Rt?=
 =?iso-8859-1?Q?mFNJFO5+gI0KGBL5lutp708ms8hawrAlM0yYbEvFDS1df1/vNmmODYU3LU?=
 =?iso-8859-1?Q?Kcx85iOwk3FTdjTEGAhSF9Sk6+r2xl1bMwXjreUJTiFaywnkg+HgAti+SR?=
 =?iso-8859-1?Q?UjqHRUaH2KCc7e8fPrpv366o86dxvVvPbW54N9wdsAgtTPeWUazvn3o7Qg?=
 =?iso-8859-1?Q?bgrnHcs1oQ3la03XoIfOxi53rFGxhhNOY+dJx/xTS3rKPURspBiULcdGE/?=
 =?iso-8859-1?Q?9bEOam9vbbpxWLSGF/pPk2mS/h3oHacZUKP66hTY4X/Z2wEvFPM7pWsZ7h?=
 =?iso-8859-1?Q?SLKBnlcMfQsg5mdC36Dt4hOb3/AQBCrIZFm/t9m+0pm5k6Bqn9VkECsE0d?=
 =?iso-8859-1?Q?GIUaQIHmOBBz5p0RGA9XpY7o2Q2VmBdYgOFZoLkQGIyU7WyejcsVyCWbpR?=
 =?iso-8859-1?Q?ea0NMp8WWVUomQWh4W8VuwXqvc/dmbY5+fWQIZT9YvoXauRVnFlf1j+6Fx?=
 =?iso-8859-1?Q?mXzAPo5ZpALNbfN4MkFKCvly1I+VxsiP3fnbUcYe9m7W/9WQvPUDjkBYy3?=
 =?iso-8859-1?Q?1oXoUrAxgIhW1G7lYHgb1jUTvRAz1nSuihVAc35aE5SwTUmkWsNmnjeqwK?=
 =?iso-8859-1?Q?l1MU9H0zDbxx4d0jgUO1+fJTQYBdtrb43qssJuSeJi2Kfxsy8daqHsA/2+?=
 =?iso-8859-1?Q?3Va1Pb4w46wL3I3htL0p/aYLt2ZABDSVoZCw4wDg4nTx44va5pNoXJ4bAv?=
 =?iso-8859-1?Q?dGtanQRSloV7qLvtwr1gnylHTiBJ3qOIzIomxPExxWTxgJOGjfKK57HrHr?=
 =?iso-8859-1?Q?aRZy1/147DUYR3hgiThbiyk82h62DgHT0+2VVqlFZ5lt58pzBPYYxDfqje?=
 =?iso-8859-1?Q?c5IgaNSyQZ9Og/32lscU8gPQ3DyzQjNEZ0lzFjC3xkdmeZ8Be3hPtKTzGk?=
 =?iso-8859-1?Q?dOZZUPdMgJkZp1pk5f6G6K5QvE+HyplFopo6sy7O9+F5f3sV4c9hpDko9I?=
 =?iso-8859-1?Q?f0zoTToUPwliaBSQp99QDbm5RDGQMxsy7GV2Ii4HiEKYqUnC7bMA7EHcHO?=
 =?iso-8859-1?Q?6qlR+eMZPA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Kp82FipAUpIb0bUhkhkfkpo2dZ4nj1PVNXgA5NHkLyBYtaF0UYYmVjL6fY4GCFCKV96Nt8y39dX8ee6xD5o6g2NycMbXUqYNyWN67zBJAQaMIGb055aVACVMmgl6PTSttYPIOt0CE2GmQD0oRu0azpEt7j1N0tonRzY70HOXIBqRjDv9TWh1uKJzm3q8YVCmMIXAtzvWLsqzLgMWZZc/gOFMSbUx9AdJ2QTmtdY3Ybh/9yY7Icewhf3+Gu3gOAcIFwfn8Ll5uoihd3GpaWQ12YAM2XYLbcCNvAwTdqLuPsek0jF4cE0ZAkQsde5QPWHO0saqzQFdiGPMyQS86XMvkw==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4853e0ce-6eec-4e19-936a-08df66e1ba30
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:38.7103 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WeqIDMq/SVQHN2R6uOqPSuhMHsMvLrU+CsVYksW9hh0HVs0iXInVqLophRnd/92pHWc3m3G5ZukdgTdnA9/Bm0XiA0T21f2emhHqWfL3NN8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6971
Received-SPF: pass client-ip=2a01:111:f403:c405::5;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The protocol has three callbacks for isochronous transfers:=0A=
start_iso_stream_func, stop_iso_stream_func and iso_packet_func.=0A=
Isochronous has no capability bit, and the parser calls them without=0A=
checking, so a server cannot leave them out.=0A=
=0A=
Implement the three for an OUT endpoint. Endpoint 0 is control, so=0A=
refuse it. The host sends a packet for every OUT transfer. It sends=0A=
nothing for an IN transfer, so refuse an IN endpoint with a stall.=0A=
Only a stall makes the host close the stream. Any other status leaves=0A=
it open on the host side.=0A=
=0A=
An isochronous packet has no id, and the host wants no answer. Report=0A=
a failure with an iso_stream_status. A broken endpoint fails every=0A=
frame, so send at most one report a second. A stall does not wait. A=0A=
stall ends the stream, and the host has to hear it.=0A=
=0A=
With no id, a cancel never matches an isochronous packet. A NAK does=0A=
not park it for a retry either.=0A=
=0A=
Reported-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
Reviewed-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Tested-by: Junjie Cao <junjie.cao@linux.dev>=0A=
---=0A=
 hw/usb/redirect-server.c | 161 ++++++++++++++++++++++++++++++++++++++-=0A=
 hw/usb/trace-events      |   5 ++=0A=
 2 files changed, 162 insertions(+), 4 deletions(-)=0A=
=0A=
diff --git a/hw/usb/redirect-server.c b/hw/usb/redirect-server.c=0A=
index 2abbec74c6..65fc9788cd 100644=0A=
--- a/hw/usb/redirect-server.c=0A=
+++ b/hw/usb/redirect-server.c=0A=
@@ -126,6 +126,9 @@ OBJECT_DECLARE_SIMPLE_TYPE(USBRedirServer, USB_REDIR_SE=
RVER)=0A=
 /* Buffer size for an interrupt IN endpoint before its descriptor is seen.=
 */=0A=
 #define USBREDIR_SERVER_INTR_STREAM_DEFAULT_LEN 64=0A=
 =0A=
+/* The shortest time between two failure reports. */=0A=
+#define USBREDIR_SERVER_ISO_STREAM_STATUS_MS 1000=0A=
+=0A=
 /*=0A=
  * The steps to read the descriptors, in order:=0A=
  *=0A=
@@ -157,6 +160,7 @@ typedef enum {=0A=
     USBREDIR_SERVER_BULK,=0A=
     USBREDIR_SERVER_INTERRUPT,=0A=
     USBREDIR_SERVER_INTR_STREAM,=0A=
+    USBREDIR_SERVER_ISO_STREAM,=0A=
 } USBRedirServerPktType;=0A=
 =0A=
 /* Which message answers the host when a control transfer ends. */=0A=
@@ -183,6 +187,7 @@ typedef struct USBRedirServerPkt {=0A=
     struct usb_redir_interrupt_packet_header intr_hdr;=0A=
     struct usb_redir_control_packet_header ctrl_hdr;=0A=
     struct usb_redir_bulk_packet_header bulk_hdr;=0A=
+    struct usb_redir_iso_packet_header iso_hdr;=0A=
 =0A=
     /*=0A=
      * The IOV points here. IN data lands in it, OUT data is copied in.=0A=
@@ -224,6 +229,13 @@ typedef struct USBRedirServerEp {=0A=
     QEMUBH *intr_stream_bh;=0A=
     bool intr_streaming;=0A=
 =0A=
+    /*=0A=
+     * Isochronous OUT streaming. The next failure report goes out at=0A=
+     * this time.=0A=
+     */=0A=
+    int64_t iso_status_next_ns;=0A=
+    bool iso_streaming;=0A=
+=0A=
     uint16_t max_packet;=0A=
     uint8_t interval;=0A=
     uint8_t iface;=0A=
@@ -1280,6 +1292,47 @@ static void usbredir_server_intr_stream_complete(USB=
RedirServer *s,=0A=
     }=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Isochronous transfers have no answer and no retry, so a good packet=0A=
+ * needs nothing back.=0A=
+ *=0A=
+ * A broken endpoint fails every frame, so we do not report every=0A=
+ * failure.=0A=
+ */=0A=
+static void usbredir_server_iso_stream_complete(USBRedirServer *s,=0A=
+                                                USBRedirServerPkt *rp)=0A=
+{=0A=
+    struct usb_redir_iso_stream_status_header st;=0A=
+    USBRedirServerEp *ep =3D &s->ep[rp->ep_idx];=0A=
+    USBPacket *p =3D &rp->pkt;=0A=
+    int64_t now_ns;=0A=
+=0A=
+    trace_usbredir_server_iso_stream_complete(rp->iso_hdr.endpoint, p->sta=
tus,=0A=
+                                              p->actual_length);=0A=
+=0A=
+    switch (p->status) {=0A=
+    case USB_RET_SUCCESS:=0A=
+        return;=0A=
+    case USB_RET_STALL:=0A=
+        /* The stream ends here, so the host has to hear this one. */=0A=
+        ep->iso_streaming =3D false;=0A=
+        break;=0A=
+    default:=0A=
+        now_ns =3D qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);=0A=
+        if (now_ns < ep->iso_status_next_ns) {=0A=
+            return;=0A=
+        }=0A=
+        ep->iso_status_next_ns =3D now_ns +=0A=
+            (int64_t)USBREDIR_SERVER_ISO_STREAM_STATUS_MS * SCALE_MS;=0A=
+        break;=0A=
+    }=0A=
+=0A=
+    st.endpoint =3D rp->iso_hdr.endpoint;=0A=
+    st.status =3D usbredir_server_status(p->status);=0A=
+    usbredirparser_send_iso_stream_status(s->parser, 0, &st);=0A=
+    usbredirparser_do_write(s->parser);=0A=
+}=0A=
+=0A=
 /*=0A=
  * USB port ops=0A=
  */=0A=
@@ -1380,6 +1433,9 @@ static void usbredir_server_packet_complete(USBPort *=
port, USBPacket *p)=0A=
     case USBREDIR_SERVER_INTR_STREAM:=0A=
         usbredir_server_intr_stream_complete(s, rp);=0A=
         break;=0A=
+    case USBREDIR_SERVER_ISO_STREAM:=0A=
+        usbredir_server_iso_stream_complete(s, rp);=0A=
+        break;=0A=
     default:=0A=
         g_assert_not_reached();=0A=
     }=0A=
@@ -1419,11 +1475,12 @@ static USBRedirServerAsk usbredir_server_ask_device=
(USBRedirServer *s,=0A=
 =0A=
     /*=0A=
      * Keep the request and send it again when the device wakes the=0A=
-     * endpoint. A streamed request asks again by itself, with its own=0A=
-     * timer.=0A=
+     * endpoint. A streamed request does not wait here. The interrupt=0A=
+     * stream has a timer of its own, and isochronous never retries.=0A=
      */=0A=
     if (rp->pkt.status =3D=3D USB_RET_NAK &&=0A=
-        rp->type !=3D USBREDIR_SERVER_INTR_STREAM) {=0A=
+        rp->type !=3D USBREDIR_SERVER_INTR_STREAM &&=0A=
+        rp->type !=3D USBREDIR_SERVER_ISO_STREAM) {=0A=
         trace_usbredir_server_nak_park(rp->redir_id, rp->ep_idx);=0A=
         QTAILQ_INSERT_HEAD(&ep->waiting, rp, waiting_link);=0A=
         timer_mod(ep->retry, qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) +=0A=
@@ -2081,6 +2138,93 @@ static void usbredir_server_stop_interrupt_receiving=
(void *priv, uint64_t id,=0A=
     usbredir_server_intr_stream_cancel(s, ep_nr);=0A=
 }=0A=
 =0A=
+static void usbredir_server_start_iso_stream(void *priv, uint64_t id,=0A=
+    struct usb_redir_start_iso_stream_header *hdr)=0A=
+{=0A=
+    int idx =3D usbredir_server_ep_index(hdr->endpoint);=0A=
+    struct usb_redir_iso_stream_status_header st =3D {=0A=
+        .endpoint =3D hdr->endpoint,=0A=
+    };=0A=
+    USBRedirServer *s =3D priv;=0A=
+=0A=
+    st.status =3D usbredir_server_ep_status(s, hdr->endpoint,=0A=
+                                          USB_ENDPOINT_XFER_ISOC);=0A=
+=0A=
+    /*=0A=
+     * Only an OUT stream works here. Only a stall makes the host=0A=
+     * close the stream.=0A=
+     */=0A=
+    if (hdr->endpoint & USB_DIR_IN) {=0A=
+        st.status =3D usb_redir_stall;=0A=
+    }=0A=
+=0A=
+    if (st.status =3D=3D usb_redir_success) {=0A=
+        s->ep[idx].iso_streaming =3D true;=0A=
+        s->ep[idx].iso_status_next_ns =3D 0;=0A=
+    }=0A=
+=0A=
+    trace_usbredir_server_iso_stream_start(hdr->endpoint, hdr->pkts_per_ur=
b,=0A=
+                                           hdr->no_urbs, st.status);=0A=
+    usbredirparser_send_iso_stream_status(s->parser, id, &st);=0A=
+    usbredirparser_do_write(s->parser);=0A=
+}=0A=
+=0A=
+static void usbredir_server_stop_iso_stream(void *priv, uint64_t id,=0A=
+    struct usb_redir_stop_iso_stream_header *hdr)=0A=
+{=0A=
+    int idx =3D usbredir_server_ep_index(hdr->endpoint);=0A=
+    int ep_nr =3D hdr->endpoint & 0x0f;=0A=
+    USBRedirServer *s =3D priv;=0A=
+=0A=
+    trace_usbredir_server_iso_stream_stop(hdr->endpoint);=0A=
+=0A=
+    /* Endpoint 0 is control, and an IN endpoint never streams. */=0A=
+    if (ep_nr =3D=3D 0 || (hdr->endpoint & USB_DIR_IN)) {=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    s->ep[idx].iso_streaming =3D false;=0A=
+}=0A=
+=0A=
+/* An isochronous packet has no id, and the host wants no answer. */=0A=
+static void usbredir_server_iso_packet(void *priv, uint64_t id,=0A=
+    struct usb_redir_iso_packet_header *hdr, uint8_t *data, int data_len)=
=0A=
+{=0A=
+    int idx =3D usbredir_server_ep_index(hdr->endpoint);=0A=
+    USBDevice *device =3D usbredir_server_device(priv);=0A=
+    int ep_nr =3D hdr->endpoint & 0x0f;=0A=
+    USBRedirServer *s =3D priv;=0A=
+    USBRedirServerPkt *rp;=0A=
+    USBEndpoint *ep;=0A=
+    uint8_t status;=0A=
+=0A=
+    status =3D usbredir_server_ep_status(s, hdr->endpoint,=0A=
+                                       USB_ENDPOINT_XFER_ISOC);=0A=
+=0A=
+    if (status !=3D usb_redir_success || !s->ep[idx].iso_streaming) {=0A=
+        trace_usbredir_server_iso_stream_dropped(hdr->endpoint, data_len);=
=0A=
+        usbredirparser_free_packet_data(s->parser, data);=0A=
+        return;=0A=
+    }=0A=
+=0A=
+    ep =3D usb_ep_get(device, USB_TOKEN_OUT, ep_nr);=0A=
+    rp =3D usbredir_server_pkt_alloc(data_len, idx);=0A=
+    rp->type =3D USBREDIR_SERVER_ISO_STREAM;=0A=
+    rp->iso_hdr =3D *hdr;=0A=
+    rp->redir_id =3D 0;=0A=
+=0A=
+    usb_packet_setup(&rp->pkt, USB_TOKEN_OUT, ep, 0, s->next_id++,=0A=
+                     false, false);=0A=
+    if (data_len > 0) {=0A=
+        memcpy(rp->data, data, data_len);=0A=
+    }=0A=
+    usb_packet_addbuf(&rp->pkt, rp->data, data_len);=0A=
+=0A=
+    trace_usbredir_server_iso_stream_packet(hdr->endpoint, data_len);=0A=
+    usbredirparser_free_packet_data(s->parser, data);=0A=
+    usbredir_server_submit(s, rp);=0A=
+}=0A=
+=0A=
 static void usbredir_server_alloc_bulk_streams(void *priv, uint64_t id,=0A=
     struct usb_redir_alloc_bulk_streams_header *hdr)=0A=
 {=0A=
@@ -2110,7 +2254,8 @@ static void usbredir_server_cancel_data_packet(void *=
priv, uint64_t id)=0A=
          * A streamed request comes from us, not from the host.=0A=
          * The host has no id for it, so a cancel never matches it.=0A=
          */=0A=
-        if (rp->type =3D=3D USBREDIR_SERVER_INTR_STREAM) {=0A=
+        if (rp->type =3D=3D USBREDIR_SERVER_INTR_STREAM ||=0A=
+            rp->type =3D=3D USBREDIR_SERVER_ISO_STREAM) {=0A=
             continue;=0A=
         }=0A=
 =0A=
@@ -2197,6 +2342,11 @@ static void usbredir_server_stop_transfers(USBRedirS=
erver *s)=0A=
         timer_del(s->ep[i].intr_stream_timer);=0A=
     }=0A=
 =0A=
+    for (i =3D 1; i < USBREDIR_SERVER_EP_IN_BASE; i++) {=0A=
+        s->ep[i].iso_streaming =3D false;=0A=
+        s->ep[i].iso_status_next_ns =3D 0;=0A=
+    }=0A=
+=0A=
     /*=0A=
      * The host waits for an answer to each of these. Send cancelled=0A=
      * before we free them.=0A=
@@ -2249,6 +2399,9 @@ static void usbredir_server_create_parser(USBRedirSer=
ver *s)=0A=
         usbredir_server_start_interrupt_receiving;=0A=
     s->parser->stop_interrupt_receiving_func =3D=0A=
         usbredir_server_stop_interrupt_receiving;=0A=
+    s->parser->start_iso_stream_func =3D usbredir_server_start_iso_stream;=
=0A=
+    s->parser->stop_iso_stream_func =3D usbredir_server_stop_iso_stream;=
=0A=
+    s->parser->iso_packet_func =3D usbredir_server_iso_packet;=0A=
     s->parser->alloc_bulk_streams_func =3D usbredir_server_alloc_bulk_stre=
ams;=0A=
     s->parser->cancel_data_packet_func =3D usbredir_server_cancel_data_pac=
ket;=0A=
     s->parser->start_bulk_receiving_func =3D=0A=
diff --git a/hw/usb/trace-events b/hw/usb/trace-events=0A=
index 5f2661748f..fd20416bcb 100644=0A=
--- a/hw/usb/trace-events=0A=
+++ b/hw/usb/trace-events=0A=
@@ -436,3 +436,8 @@ usbredir_server_intr_stream_start(uint8_t ep, int statu=
s) "start_interrupt_recei=0A=
 usbredir_server_intr_stream_stop(uint8_t ep) "stop_interrupt_receiving ep =
0x%02x"=0A=
 usbredir_server_intr_stream_park(unsigned ep_nr, int len) "parked IN packe=
t ep %u len %d"=0A=
 usbredir_server_intr_stream_complete(unsigned ep_nr, int status, int actua=
l) "ep %u status %d actual %d"=0A=
+usbredir_server_iso_stream_start(uint8_t ep, uint8_t pkts, uint8_t urbs, i=
nt status) "start_iso_stream ep 0x%02x pkts_per_urb %u no_urbs %u -> status=
 %d"=0A=
+usbredir_server_iso_stream_stop(uint8_t ep) "stop_iso_stream ep 0x%02x"=0A=
+usbredir_server_iso_stream_packet(uint8_t ep, int len) "iso_packet ep 0x%0=
2x len %d"=0A=
+usbredir_server_iso_stream_dropped(uint8_t ep, int len) "iso_packet droppe=
d ep 0x%02x len %d"=0A=
+usbredir_server_iso_stream_complete(uint8_t ep, int status, int actual) "i=
so ep 0x%02x status %d actual %d"=0A=
-- =0A=
2.43.0=0A=

