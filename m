Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C2A606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=IcEVQakt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjCc7-0005DF-Hf; Thu, 31 Dec 2026 04:38:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xjCc5-0005Cf-Jm; Thu, 31 Dec 2026 04:38:25 -0500
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xjCc3-0000d1-Pc; Thu, 31 Dec 2026 04:38:25 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FuTPx7CJ9Jjid/m05TaKzL7mRjsj0/b5J9PbsPQaUbE4mFii2z4z3uFaIFC55IO0YQtCms6s6SCJFopbuXyC0vISb58eRGFZfCTvYuplZS0mALgTUFHNMu3SxZzehQKyIgfeN+0TtBbnLM3i4OCXFYHwSCWX6Ni6GIV7TYOWREv5usXeP+zeNUpCiJuQd2zlVbMYFJ1z+cBUrEAKGc3YFmig8wKmv8HaybmQyvOp1bFrh+U/s5MRqJrrX1Ds4kBUJhBU9y8FCrm6pU29nNPvpqXt6k9umUoBflVuhalRSUpV9Ul4CZ+EFDjfyOy44WqGxoL+Ta5kgqalqXtag0zMHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SKaBVAKeAkUM4Bz3inpHCIDvWp3zfFDFIOBfNMf0n/w=;
 b=VL8laauN+UfK/9cIitjEgNthXn+bqQ++8HZDdu+4OoWyZ1qQbaVNx9fupwRzsjJ5Ynd5WI12Vm2zntTUlz1zt2e1NDgnms7NjaTaVH31MvCv3RaURFZ+F/s9SFB5MpzkEWFcmMlhKmIgxuP6rzSQoQJ2J0DXqeMhuj4rWz6+9eaF3Leh4m0MoS/uqE/Dil4Vex8cjgPyuVImk7zrdBgNLSiY7Ima+S9anWFuVKej9yeogEfKx4Gjw7dIGnEVCnkgZAuwxJMYDK/U7zhVNOMSDK9X9/u7HZnsS+NhJk4JAQGzusdrxEQFYhBtoNl8FL7MrXxHQkkQ/9wda67/ddKrIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SKaBVAKeAkUM4Bz3inpHCIDvWp3zfFDFIOBfNMf0n/w=;
 b=IcEVQaktrq0PZJjMISuC0YcHBJpgIrLOpUelDN1fAJ6dl4jFM6ytc8jhaAfN/361E0f9wj62aR7VrY3ssy6XoPyafkWRXnRdb+Uy3NtVSiT1hBIPkvXnTiyRJ9NNJzaH+u6RBw6Xq76y2gT8YFRrXU875oeqQMlygBt0omXsypj24j2OiGS/ShBrqfQyh7pTs4RQEwC9kFmNvJZxqW5WZfuJvPNA2R48CpYI9lv8L9oilZ4PgXN8f7chyBuAacf8zd/ZSsJHdbV5BbyPr/gbQXHxtghz54KjPsabxJ7k0MjliXnUedPmbr2lqJsMse0DA27dUiUK1q2woO44zV+D8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by AS2PR08MB9476.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 09:38:15 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 09:38:15 +0000
Message-ID: <05518a89-a01e-4c47-ae49-ea71f66d6af4@virtuozzo.com>
Date: Thu, 31 Dec 2026 10:38:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] ahci: Check Bus Master before starting DMA/FIS engines
To: "Michael S. Tsirkin" <mst@redhat.com>, Michael Tokarev <mjt@tls.msk.ru>
Cc: Abhisek Panda <abhisek.panda1@nutanix.com>, qemu-devel@nongnu.org,
 qemu-block@nongnu.org, den@openvz.org, jsnow@redhat.com,
 mark.caveayland@nutanix.com, andychiu <andychiu@synology.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261103053422.615686-1-abhisek.panda1@nutanix.com>
 <6f2d9e65-37ba-4bd9-9a4b-a1d583bb0e37@tls.msk.ru>
 <558fa819-d0e8-4d7e-9f8a-95392b58e924@tls.msk.ru>
 <4efb5566-adba-4170-82c9-f820ec21bc1c@tls.msk.ru>
 <20261231030626-mutt-send-email-mst@kernel.org>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261231030626-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR01CA0047.eurprd01.prod.exchangelabs.com
 (2603:10a6:803::38) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|AS2PR08MB9476:EE_
X-MS-PublicTrafficType: Email
client-request-id: e75d57ee-8f49-4b9f-9925-1fcb70b737fa
request-id: ccad4651-03d3-4980-a654-08df6721cb85
X-MS-Office365-Filtering-Correlation-Id: ccad4651-03d3-4980-a654-08df6721cb85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|10070799003|7416014|376014|22082099003|18002099003|10067099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: oAxPl4Q1koA+wLb2CQMy8XgoJbdpHceY+U+6yKNKn9D0LRPABgVu9hefPdp8PxqUqm+hdgStcRDg7hL2q/oHgmB2ipBVv/PvepKrovrHJlTX7EDoRx3INBjeYMNak6dmf4DXGGnR122voeb4QMzlZz+o8ABXYNfOObzPU/NJLu0Sp+feYLE9Ol7MyDEoPSxNTbklPvkh591d6jgJXJ65p+SeUXmJJdLS//uC7DqI1D2kNw/OGUeFntfeilfgupLMG8uLS5cPvMCWX2lsTWsUwIcA5nHX2TYhHInRXOykjh9JADf8FQtaj51dJxrtcGhakCs8RXQcIoCOGueLDGYz60haR2lDutsNnTs9xE18YzCn9gejevxS3st0C5yxcdXZ8P7LTO00VgG32+bzw4u+HTS6TNnuq395Ugu7ghgJ8wuWuKKJYSFWyvFLDBdC3RoeoB8kBvdmSalwRFk2OXqYAke4IFnntRwN9hMYrkswyRhmo/RmjM+094iU+3phKGnVg+tfv0+a4OrZTFKdg/I6EYgFVibJCb1MNdlcbRhRgyGAEsuo0LpDeFwMSRaxx5fJHzKdt50FYGnrYRiWu5tyE4Lu9JunHmz0P6ThFfJo5BqZooo0aC+yeGxwRs3ertM5xXegEVQ/gpvp8l/MFzj/J12BI7u9l+1AxJ/wPWQ15bg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SUFuSVRFUmZLNVQ0ejRyR1lONWtaMVh3VThHbUhFU3RQWExncW5sbWdBS2pK?=
 =?utf-8?B?bkxDTGNvNVBsSm5FNWt3TkxpOU04Y29vcGRqVU1QcmVENDFwT2drbzgzek1m?=
 =?utf-8?B?ZXdvN2F3ek1hTlJsUFlsRVN5MUdEaVFaM1N6dXpOOG1kUXVrRklWa3l3d3JT?=
 =?utf-8?B?TFowNXg3elFrY3pHSCtDa2pJMjN2UVRDRkdnbjc2aHFENnp1bzRjM2VPSzJW?=
 =?utf-8?B?UU1zN01UTi9WQ0hRRHBDb1VtNzF4d3d1anM0UUVVRWZ1a0diQ2wwSFNCWlJG?=
 =?utf-8?B?WHhTdGhUL3J3R3B1MFEwVFpqVzN4SENqdG54MHNKV0FuQVdDMWt1Y3RTdHNp?=
 =?utf-8?B?d1h5ZjRweGhOY3RGaEVUYXBCN1F5OEN0SThXT09iMDN5N29MZXZ1b2lONVNx?=
 =?utf-8?B?QmJqa3RKK05FTTM0VlN1ekJ0dlE3Zm5MdlQySHJCNTNNK0srUlczbk8vQ25h?=
 =?utf-8?B?N21VcTl1eFVCcUlUMzI5OE56MmlSZ2lYbk5WNm0xTFZFakgrWkUwdkR1Sk95?=
 =?utf-8?B?T2hTRXNNak94UkFPaVNtSm1yakE0dlE0MVEvUnpYb2RjclJjQVZzSXpXdVh3?=
 =?utf-8?B?TjlIQW16TS80VFpKc00vdmNwL3Q0Zkx3dWxRa2hBbUYwUkkrNUJmaW1iZnZn?=
 =?utf-8?B?RFdtR3l5NmxXcjFtVkcxbnI4cTVlSmJPQitCM3pOdE11UzBCQzdCRllwYVo2?=
 =?utf-8?B?czIvT2VaWVhuV3N6SzN3Y1pHZUZSQi9CNisyWkw5M3NhWnlWWDlmalBQWXpv?=
 =?utf-8?B?dlh3Szh3M2tLdjhMMlhOK2hZOGZsUHlWMWg5YWxGa3JzTnZHNUFiNURMbGo2?=
 =?utf-8?B?S3Mzakp2dWIvejJBK1F2TzhKSU5lbW9GSmdSRkM0NkFkMmxZWTEzQnk5LzlX?=
 =?utf-8?B?Wnp0bnVhVjVIWnhuZ0o5WFVJSHhBYnpKS2JWVHkrdXhtOXk4cTh2WitNclpj?=
 =?utf-8?B?VjdTMWNrcmhEUHVUSFc4bmNPZ29JT2lCTzdQcDNhUmU3VGFkZ3I4TTlCbTM2?=
 =?utf-8?B?TVdwVmQ4ZjdLTUdoK0pBaTlFRlRUK0tZalh2K1ZIbjZyOEhCNzVEQ054dWVU?=
 =?utf-8?B?dU5DQmkwTnFLbEluUERUYTFTeXJCVFdmQVp0ei9ka010T3lCeFVRbnV0TFFI?=
 =?utf-8?B?Z1pQVG1ZeWdHZnhqdSttMU5kOEFNTGM0dmtHRnYzUmJDSzZWNi80TW9XQXpk?=
 =?utf-8?B?U3JOVXM0S2pFR2U5aEhsZ1p0MG9YYjFSYWdFN1pHeEJiaUtzRzJ2eWt5d2Zh?=
 =?utf-8?B?SDBnZXJvQUNEME5LNlJBZ0lNN055dmJGU2RLWkw2MFhqazMzZE1mQTVQaUhI?=
 =?utf-8?B?V3o4NVBJREtNWVVKaVAvQmdmSmVBcEpKNDliTTdwcnVLa2ZnOCtQVGkxOS9T?=
 =?utf-8?B?L0hhTVRacFRITWZ5WStCOG5wZ3A0cnhhOW1QbzBpWGRncE9xeENsK0lUdFJY?=
 =?utf-8?B?eHV0cU5XZll4Tmt5ZWhEZVd4aHVSZzBTSjIyaVR5VDJyWG5NTDNpam40dXVt?=
 =?utf-8?B?L09OT0xkUlhFTkMrMFNPYkFsNFdKVEQvWEpwYk5wNnNZWVJLemFIRW55QXk0?=
 =?utf-8?B?NUZhanZDSThueFBhbXFQaTA1NjV4NmE0dEN4RVhIakFxdEVTVEtmU20vNXov?=
 =?utf-8?B?dXdsT3FUVjdMTlFLTnpLSlVBR2dsMFozM0xiemhKWHM1VXUwUk5hd3gzaXVu?=
 =?utf-8?B?VWxFRGxIb0Jhbm9XVXNYZEJXMzFlSmFIUHpjWHpyNVZlRkJhWUF2UHgwRCs2?=
 =?utf-8?B?TCtLb25wQ3RNNStxekN2TlNYRlpyVFZZSGxkQTMxWDlzU0JVUTd5SjFTdEhj?=
 =?utf-8?B?V1pnMlpzKzRsVUhtYXFqWTZwTlhlOWt0VSs2VWFCQnFqdWp1MnZCN21QdEd2?=
 =?utf-8?B?TjBoK3NkT0NnNGVvdVhKYXpFbVBoRE9ZdlUvN2kxLzhzWVhYOVNkV0V6d3ZP?=
 =?utf-8?B?R2ZuVXYxbjIvVFFod2p2ODV1RHBJaEtsRm40ZEhDMC9Sdk1Ja1ViL2lPcG11?=
 =?utf-8?B?Znhsd1M0WnJOYmRxbmVWMGJOY0R6ZHBsL0VHQk1hbzZ2VkdTVERSbC9aVWV1?=
 =?utf-8?B?TDIwb1lnMTJ2UEUwR21CKy90aUpxZWhRcUdtclpYY0xXZmFMR2xOVDRqbVVw?=
 =?utf-8?B?enpIODJ0c1NNVUJUakVhenRtUlBUc2htRFZ0c0FuTkNCQWwxL1RwRktOdGtT?=
 =?utf-8?B?UkpickxGa0lKVXlMQ2NyR2pwTEFaanFYemJYM1NsSTJyaCtMSm9YSEhSQ0hP?=
 =?utf-8?B?SCtoVE05YkRHZERGemU4TWUxMGliOVVxZkg0enBKUmNvUWZlMmVhRXZIb0dP?=
 =?utf-8?B?UmNETEJHRjUvV1hrdkJ1QU5GUVlCVlp3a01yZjBicEZRQUowZE9kcjNicTlx?=
 =?utf-8?Q?TKd9++o4HdABogGPm8HsCuTe9jMBanGy1e7RycXiPAwUx?=
X-MS-Exchange-AntiSpam-MessageData-1: aNOSq+tnGToB3Q==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ccad4651-03d3-4980-a654-08df6721cb85
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 09:38:15.7803 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GYItyhBZWcnpzixVg0hju8Ns3B+OGqXQZzyemM3sg2hdcvtExSln4ZsZ4j1vNc9URgqPFVv7TO+rvDF4gzguOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9476
Received-SPF: pass client-ip=2a01:111:f403:c201::3;
 envelope-from=den@virtuozzo.com;
 helo=AS8PR04CU009.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 09:07, Michael S. Tsirkin wrote:
> On Thu, Dec 31, 2026 at 04:34:10AM +0300, Michael Tokarev wrote:
>> On 12/31/26 04:03, Michael Tokarev wrote:
>> ...
>>> 10.0.x series lacks commit v10.0.0-1264-g8ff9e1def0e
>>> "pci: Cache the bus mastering status in the device", which added bus_master_enabled
>>> field to the PCIDevice structure.  And this change uses bus_master_enabled.
>>>
>>> Now, should I perhaps pick 8ff9e1def0e to 10.0.x, or drop this change from 10.0.x
>>> series?
> 8ff9e1def0e is trivial so I would say if you have a dependency just
> pick it.

This option looks best to me too.

Thanks a lot,
    Den

