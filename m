Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2094C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=lfdJDJZq;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=WV6vlyKw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfvbF-0006Dw-Ik; Tue, 22 Dec 2026 03:52:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thanos.makatos@nutanix.com>)
 id 1xfvb9-0006CT-8t; Tue, 22 Dec 2026 03:51:55 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thanos.makatos@nutanix.com>)
 id 1xfvb4-0008L1-Hb; Tue, 22 Dec 2026 03:51:53 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5V7524070344; Tue, 22 Dec 2026 00:51:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=h9akV+4GpRcpB7tlU6FfV6pq0kBWL15aX29OwPFPo
 6I=; b=lfdJDJZqmYzYd0a6/9uzy1bEaATh6T0TfbLtFfK8kKTmKtRObrPsVCG5D
 iHXTQyYMmvwsaZIFoI70hn4sxqug0Z3DHJCdBiJw/+2uT43mpJPfCYok1KeIRwPi
 pafMHvwoeMtBOTU++D1FnPd/ER8FXiR0lSKxsUQxn+oOLz7wJ/dz1huM0sc+SKRH
 3Yo/8GuCRRdriN20tyLIl0Ewsle7SD/HF63AaXgUspbcqCoYStHWsJOzc55FCzAG
 CCfqsAYTdyXXaGZoH6M11qx0iUMlGSqO2HSq/bHNfUq4HQXgzj0IH0o80j/mCfre
 vRv7Bv2W03zfhph6zY8DzoLK0q5kg==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11020139.outbound.protection.outlook.com [52.101.85.139])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jnrbbdgc9-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 00:51:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JrT4B/RbF5vo8ussoPxfBLWEqhGuuxmUYpQ6j6zJ9SLABog3q4B+9FVEApOGmEbOEY3+hGeiQ/8W+mNnX+ZPYTv74Mem0ShOMDN6FUZcmwYwVSmtKchqHqot3cCxVYguDQiZhir/Oz6rBdvQefzUAPMZEozjMVJJZhmkTLc6MGmUkAjcNqU2jyhBOU1C5Gv+uCVA7v5CPGAowMNASV3hq19j9wwGTMiluBZUQ9JvXuI2ZIWXkuzzl5Jcm/KEMjQhfeFBH+DS8xTgBNmqHMp46LCrK//aWV+mQNidxql+V9Vd8Qxizvwzg1/ms/7/o7HeFF/I7C0TJZGpCI2oSkhoig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h9akV+4GpRcpB7tlU6FfV6pq0kBWL15aX29OwPFPo6I=;
 b=fEqSFhnwQFOIFBPgk5Z5HgjNj4SXs/QVRBQhqBeQYSN8cueoPvSPjGavS6PgVmViUxRiQAkD3G580zxHbrjcH2OCwE9hD3OIL/6gPkFoTXTykLMNNtI6ee8/2uHbFwGSX0TBqLNPJHdYsshdG90VNtbKsytdiXZInZgCQuQuhq9PRjTlljqj8rar+Uh87GT/PAkPEXW8YXcU/NR+DhC0E7PHkTa1q2fmnw0jtj0aZbaS3lqdCK3GMkHviKQ8SGj2CttwaK8snn7Ktibq/ehCLGp7jgR84Jfep/zOke144S/qHxC7tpqKIZ+SMLk/wX5dHMK2yd/tVZmquppgl5Lk3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h9akV+4GpRcpB7tlU6FfV6pq0kBWL15aX29OwPFPo6I=;
 b=WV6vlyKwXMtxlVTsG+3I3LPLr1Dl1uHxR8avmGDc2MVaOye8UQZSW6W98/9ZfJuvggy9k6zUSqzB2/yLhhMpHs3Dxxvpl5qcI0YJNDFUQ1A7mx7i3LReSQY/9pAhtfMEUGrhJBDnV/lk4bTY986IV1OzJtVYQh0HDoR7Eg0wcbQ73rIFojngrqQ9MJOYjYrGtFXX7iRTWYu/iGieBWFmtbNXpfU98HYx7p94rJQZkYOPQP8VxaTYbydbzsCh9DFu7fExidQERw72kkqlylLRc/aCchu2S4zntXdE/CCmUAQOVVSnYcxsRjhePIkX2r5Woq+phLQKiyvxTmOhxFlcbQ==
Received: from IA0PR02MB9462.namprd02.prod.outlook.com (2603:10b6:208:406::6)
 by BL3PR02MB8988.namprd02.prod.outlook.com (2603:10b6:208:3b8::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:51:43 +0000
Received: from IA0PR02MB9462.namprd02.prod.outlook.com
 ([fe80::c493:aabb:b834:f53d]) by IA0PR02MB9462.namprd02.prod.outlook.com
 ([fe80::c493:aabb:b834:f53d%2]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:51:43 +0000
From: Thanos Makatos <thanos.makatos@nutanix.com>
To: Daniel Paziyski <danielpaziyski@gmail.com>, Elena Ufimtseva
 <elena.ufimtseva@oracle.com>, Jagannathan Raman <jag.raman@oracle.com>,
 "open list:All patches CC here" <qemu-devel@nongnu.org>
CC: "qemu-stable@nongnu.org" <qemu-stable@nongnu.org>, John Levon
 <john.levon@nutanix.com>
Subject: RE: [PATCH v2] hw/remote/vfio-user: fix msi state setting loops
Thread-Topic: [PATCH v2] hw/remote/vfio-user: fix msi state setting loops
Thread-Index: AQHdkaRK2aO/ox96yUqraIEIH+iGK7dov9ug
Date: Tue, 22 Dec 2026 08:51:43 +0000
Message-ID: <IA0PR02MB9462FB78342EF07F6EF7D4138B58A@IA0PR02MB9462.namprd02.prod.outlook.com>
References: <20261221233635.15658-1-danielpaziyski@gmail.com>
In-Reply-To: <20261221233635.15658-1-danielpaziyski@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR02MB9462:EE_|BL3PR02MB8988:EE_
x-ms-office365-filtering-correlation-id: 0d6ea81d-ed70-4ffa-80ef-08df6008cd66
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4133799003|22082099003|18002099003|261021135927099003|261028144727099003|261026135527099003|261022105027099003|261021121427099003|261021133027099003|261022113327099003|261022115727099003|261021123027099003|261102123227099003|261021130227099003|261022075727099003|261009223027099003|38070700021|261026121527099003|10067099003|261026130827099003|261026140227099003;
x-microsoft-antispam-message-info: uJWV79S9QbefgzjvxKuZvVT6FDgQZYb1jc9BBQ6KRYUW62I8aHKOAoYGeWQ0piiJPI/tgnMJQXUDTCTEiyfNRTzmdx34hwgoKVKWw0DM1pSqBwJIzounbBQmYnq9ADrHdANwCsIaxzTFMafGhfihICvi+QV4+9P53COB0wkdDX/mkI1/LGXcy7ZBr+kXhxfbyomFWIvvMdhApmPYqSv6CP5DLc+5JdiSOaZ0UhgyspZa0Vqg9gg19R3I897JO2RWvY2xPeVEMVqHlFx1GGrVBEW/oH3PP4fr/w9lARLx16kkUKUodzE7xioPKAlzHOk8Kqk2CBM15y44WQgmqRVw1C/6FEc8skr5UVUZljgKrjSEHz0+SEf8VUnjOq3J6Pe/3EZjwVuSQDeFrhfgIxIRj9x0xO7jVjJtfh/CTsyZO2EJMcFboIYII7pe4jNWtU/hSLZX5yvSVYWLfZ0HnybEDFW/CAwUbo13DpywoTEPcPtKkYUid5IvjGxreOkGj/rA6og2ix9htrIuGrR7qvT4REhfslzf6oRh+zEpyOSdDhpZ41V2EOpIXnr95SyiaT/4kiok7W4Uod3MafO3nWNohOR7AyOka2TaJVLM30OzWt0xYqXKDX4XV9DEzX6tiFlCP9btY23Ky3DfqrxhJC4J7JIVnegeowhtXZ8Yz4zZ9fc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR02MB9462.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4133799003)(22082099003)(18002099003)(261021135927099003)(261028144727099003)(261026135527099003)(261022105027099003)(261021121427099003)(261021133027099003)(261022113327099003)(261022115727099003)(261021123027099003)(261102123227099003)(261021130227099003)(261022075727099003)(261009223027099003)(38070700021)(261026121527099003)(10067099003)(261026130827099003)(261026140227099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TDBNNkFReDFOMkQyN3VnRXRwTVZDMUZ1NTJDeWxISElzQ0kyNXdmVEFOTzRC?=
 =?utf-8?B?OFpHWFF6MmlFVUxqc0hqL3h0TDBuWEErRHplVkNSQ1A2clRRN1JpZUdhcU56?=
 =?utf-8?B?dlB6ZkgwdVlBbDFMd2d0aXVFRkNkN21yRW1QM2VWVi9wWXhITU14emU5NzJ6?=
 =?utf-8?B?bjNvV2RKK3NKS3l4dTljaFpnMVJBbU5CQzlIM2w3TkRKKzRJSk11V3RCd2Fw?=
 =?utf-8?B?bVh4MlVRT1FLSGlwdldNUzFnaWZGTVdBVU8xWGRteEtZUUkzQlErTFNXWS9D?=
 =?utf-8?B?S09ZZC82dytjakg4WGRXdXFTa0krOS9YZ1RjSm9VVHNReDlGcnZGb3Q2UU85?=
 =?utf-8?B?a2dUVlMyUDR6WmxLVk9CNi8ybmoyeG1DeExXZ1NqYnhxM0hoRExwSUlUeUU2?=
 =?utf-8?B?REdlY0FDZG05WVN5cFZ1YVNzRTRtdkxRbXU4SmQxckt1MVhzejVOdjQzUUda?=
 =?utf-8?B?a0t1S2o3bzVvQ05ycjNidFVoOEFDbG1EOEtoNm4wNVJtZEtYODRoK0NtR2dv?=
 =?utf-8?B?b3ByQWQ0VjNvajZDZDcweWYvdkFNUW5HMUczMVNSUlFRUjFlT3kzbGNKakZr?=
 =?utf-8?B?TGdtcCt0MjRncjNINEVicE5IbFpyMUd2UExFVE1mZW5CSnVzOTdqUGpqd1Fz?=
 =?utf-8?B?K3pDbDQxYVJaMHdZb2FReWI3L0orWmRFWG1JR2pNN0ErZERTa3NKbDc5ejlK?=
 =?utf-8?B?Vnh1UW1yZys4WjdZMEN5WUpXN2dwZDZOYzFoL3ZtYWNUU0ppYlhSYi9WNWZy?=
 =?utf-8?B?UFIzczVwRVc1eHFmWDJWSHRXUGt2ZW04d29CbWozTFVwZ1NwRHhrQ0ZHRGth?=
 =?utf-8?B?bXV0YWFpWDlIZmlXdU5RUHFBK0djV0lDUDVCRXdoK0lldXQ5SGVwWEllZU1t?=
 =?utf-8?B?UWE2dUwxUXFsRnR6aGdkTFA0YUZDNTZVNXEzVjRrVDR2R2RjeGFSS05BMi91?=
 =?utf-8?B?aGRnL0phMDJNc0paTXo5bCtBZUFYTWVyRnNIaHBLakVJREVBdDB3TTRUZk5s?=
 =?utf-8?B?Y1AzN0VoUk9hWjA3NXRjQUdadUh6REF5cTdkRmZHcUMzUVFJbzhrd2ZxcTlp?=
 =?utf-8?B?VkxESUZNcFl2dERWRVhsbXVXT3Q4d0lvM0F4c3RteE1jUkpYb1NrY0JoeG5h?=
 =?utf-8?B?NEd0V2JLVFN2WlcxV0xvbnVmQ0F3cHRlWGFpRmNTREFwdWo5Sml3eWpDTzNu?=
 =?utf-8?B?T3Q1N2diZnY4VVprb2dham1Ca1lEN1BJSzJITUhnRXMxODJpSlE5bDFoanBJ?=
 =?utf-8?B?dVJCTytReVEwNFFFUzVnVkNLZXU5bFlycDAyVlllZE1GY3JKRGhzeTlBSlZZ?=
 =?utf-8?B?UDNaL1JQYmdPejNDcjh0ejlhdERLUmRXc3hpWitNOGJUajlPLzF2WWRBT3hm?=
 =?utf-8?B?MlRUb3ZwYVMvVGxCamszeXQvV3ZXYnBpQnpHN2Z4YVliNmtRSzVlK1JsekpD?=
 =?utf-8?B?YWxYVXhTOHJLQllINytpZGJCc3R5eGlGZ0Q3ZlAyQllGaG02MXFsN3dzNEpM?=
 =?utf-8?B?ZlowUFpvL2JQcFNlUFliMEtma1dhYW4zd0puT0gzTXVQNmhQcDQ3QzRHdWdi?=
 =?utf-8?B?VnBzcHNHa0Y2aWhkTlMzQmcwdURsWUdqbEEyZXZWYWl0TDlnRnA1aXM4VEJO?=
 =?utf-8?B?YlNWYmFDU3JvTnc5V0FXdUo4d0pmOTBsOURadHpYdmdGa3V5V0pkQjVzaDly?=
 =?utf-8?B?THozRE5KVnlJVGZYNW5VTEVNakhTbCt5SE1zSG5aQXhIRzlZdDJFWnNnbGdC?=
 =?utf-8?B?aG1iTlZYdmNOTlo2N2w4WlFlT1BHNXFYMGhmcUwwdFIrL0pBRzQvVTZVREdH?=
 =?utf-8?B?N2FQQUlWOEE1S093Rm9LTnlUWUFBUnJvSXhaNjdkakFuRjNCZG83Y0Q2R3Fy?=
 =?utf-8?B?U28zVHA4a0ZpRUcvdklWOEplTlE0YnovSDNia1NhYmZ2b3lrcWtXL2txNU5S?=
 =?utf-8?B?akwrUzlsRXlIWjZZOERSMnBNZS9RLy9FQVo1NnpQR0hUVmpubldzbVduWUVN?=
 =?utf-8?B?V2p5UTgrRVc2cHA3VnZzb0F2SVRLOFA0MGVTU2VBZ3JVbVFtVnpBS0k1NnRL?=
 =?utf-8?B?OHhZaWt5RVlWN1BjaTNLUlNqRDJUWTJwRDZjOTNZOGd0MldqTkdoOTVnRlp1?=
 =?utf-8?B?RDFYNHFRMUlnMDdtMm1TdVIyVDQxSURZTlNuTW81OEN3UHc1U0dKVnZLQ0M4?=
 =?utf-8?B?ZEYyNXhydG1zY01na2dobTFMYVBDYzRQWUZnZkdxcEFPZk15UWVFcTcycDdR?=
 =?utf-8?B?aERyV1o1UjU3WExIeHFKcVpTbEdlckhnZVhpUjNQeTFJaDQyd2FkS3Z1QkFx?=
 =?utf-8?B?MHIwOHExenRuWDdENit0QzVrTTFsWUQwRjVoUzV5SGJiUnQ2eDN5Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QwTP7SFJLFERlAljGVlNkAu6AqTHJ9+nd5gmFcsiQney328Xk6RyTqN70mhKatpQFkUXCwb13FBk+sd55mGpxwS71tpX90BglG5tUwi3Rs55I1bMUe725Yzw+AEEKhlD3PRCy8Hz3s2i9/QnKcqU2VuGtcFhzEkf57c+nqMMbQ5Gq79j0FGSy7bFTGhuCEn+pz7LjfXj3gI+8cdcCoptQBEmZNXHH0EmMJD0G84z8hNbdGFmR+rhEnEWL9vHy4fxjYMJjwqIuE4+GikXSD5Itb2h2PHOSpuiIhqvNFr5z+sgbmzkKbR7HD6i3/aayM7tuUkQSLJcodOpkupc86+mpg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR02MB9462.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d6ea81d-ed70-4ffa-80ef-08df6008cd66
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 08:51:43.1629 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xhrYb7jv7IvN2iFeirzzgMhzT7dNJSPI5neZmPehFZIdKbY1THGV/gD7IKT3TEy7VEWo061lopLoBLD8CeSG9UY53uphzSPqZdZB2I3luQQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8988
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXwPLy9PHl6abT
 4z/B+yRpAdSl733mFUReCEot06jqt7a8UdkSkyr8L14rDd4WeyTfw4COnM9fIT+K4P80y1Qjcjf
 uuyhyE84PV/iYsFzYCscjqiy+KFrDKY=
X-Proofpoint-GUID: DkEC0-hVyxfYut_x1z8dIIMWBA9HA_oP
X-Authority-Analysis: v=2.4 cv=FtmQbGrq c=1 sm=1 tr=0 ts=6b2a3a22 cx=c_pps
 a=yPl/2jKJfmFB63Fwg7reJw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22 a=RpNjiQI2AAAA:8
 a=69wJf7TsAAAA:8 a=yPCof4ZbAAAA:8 a=pGLkceISAAAA:8 a=64Cc0HZtAAAA:8
 a=I_rnh1ucqXd73JyggwAA:9 a=QEXdDO2ut3YA:10 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: DkEC0-hVyxfYut_x1z8dIIMWBA9HA_oP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX5XfUB33iTa6C
 Kp4S+0xaCIpKiWVho2IVpJE3RGoAgPEIM/tMAFVGNyNoiikTdm3Ve6nsd8izDgrMcHTsQwCtqKZ
 z1xIPEojV7Q8bVa3D0ODP5f/LydlIEO7M/D+VuTbUh9U77ey8/ApmGQ5l9CymBfjQWZAA2uqkJ9
 iXr6Nyjq/nsfbw65qL8EVojOm+Kj/Kkj8GsnD4ZrAKs0A0ijcUecLSMkM3GtM14taGb6kGXgPg2
 UgL7nBdJUxoAbBTMmXmZ4DBEoLNvGPioJR5bLQS5W/5F8A+7SBymgjENYF3e36ne4Oz87YWf4Z/
 cAaRZWIkfFQWaGGFdpNstAdnLOwpEBST/YUjHz0LvulzUAtQLaSIi6WmOD+v3vx9r8dOxjC1Hke
 G4DkyceYrBCuysWkljskuBwS8hQKSckGDo7GxqKh5TeDZ4O2IrbMaeXS+eT966Wze57ml1jcYUF
 epLxVn0YOm+e4C6LhLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=thanos.makatos@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBxZW11LWRldmVsLWJvdW5jZXMr
dGhhbm9zLm1ha2F0b3M9bnV0YW5peC5jb21Abm9uZ251Lm9yZyA8cWVtdS0NCj4gZGV2ZWwtYm91
bmNlcyt0aGFub3MubWFrYXRvcz1udXRhbml4LmNvbUBub25nbnUub3JnPiBPbiBCZWhhbGYgT2Yg
RGFuaWVsDQo+IFBheml5c2tpDQo+IFNlbnQ6IDIxIERlY2VtYmVyIDIwMjYgMjM6MzcNCj4gVG86
IEVsZW5hIFVmaW10c2V2YSA8ZWxlbmEudWZpbXRzZXZhQG9yYWNsZS5jb20+OyBKYWdhbm5hdGhh
biBSYW1hbg0KPiA8amFnLnJhbWFuQG9yYWNsZS5jb20+OyBvcGVuIGxpc3Q6QWxsIHBhdGNoZXMg
Q0MgaGVyZSA8cWVtdS0NCj4gZGV2ZWxAbm9uZ251Lm9yZz4NCj4gQ2M6IERhbmllbCBQYXppeXNr
aSA8ZGFuaWVscGF6aXlza2lAZ21haWwuY29tPjsgcWVtdS1zdGFibGVAbm9uZ251Lm9yZw0KPiBT
dWJqZWN0OiBbUEFUQ0ggdjJdIGh3L3JlbW90ZS92ZmlvLXVzZXI6IGZpeCBtc2kgc3RhdGUgc2V0
dGluZyBsb29wcw0KPiANCj4gIS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS18DQo+ICAgQ0FVVElPTjogRXh0ZXJuYWwgRW1h
aWwNCj4gDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tIQ0KPiANCj4gdmZ1X21zaXhfaXJxX3N0YXRlIGFuZCB2ZnVf
bXNpX2lycV9zdGF0ZSBpdGVyYXRlIG92ZXIgYSByYW5nZSBvZiB2ZWN0b3JzDQo+IGluDQo+IG9y
ZGVyIHRvIG1hc2sgb3IgdW5tYXNrIHRoZW0sIGJ1dCB0aGUgdXBwZXIgYm91bmQgaXMgaW5jb3Jy
ZWN0bHkNCj4gc3BlY2lmaWVkLg0KPiBGaXggaXQuDQo+IA0KPiBDYzogcWVtdS1zdGFibGVAbm9u
Z251Lm9yZw0KPiBGaXhlczogMDhjZjNkYzYxMTk5ICgidmZpby11c2VyOiBoYW5kbGUgZGV2aWNl
IGludGVycnVwdHMiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgUGF6aXlza2kgPGRhbmllbHBh
eml5c2tpQGdtYWlsLmNvbT4NCj4gLS0tDQo+IENoYW5nZXMgc2luY2UgdjE6IGh0dHBzOi8vdXJs
ZGVmZW5zZS5wcm9vZnBvaW50LmNvbS92Mi91cmw/dT1odHRwcy0NCj4gM0FfX2xvcmUua2VybmVs
Lm9yZ19xZW11LTJEZGV2ZWxfMjAyNjEyMjEyMzE4NDEuMzEyMjAyLTJEMS0NCj4gMkRkYW5pZWxw
YXppeXNraS0NCj4gNDBnbWFpbC5jb21fJmQ9RHdJREFnJmM9czg4M0dwVUNPQ2hLT0hpb2NZdEdj
ZyZyPVhUcFlzaDVQczJ6SnZ0dzZvZ3R0aTQ2DQo+IGF0azczNlNJNHZnc0ppVUtJeURFJm09d2hl
NHBqbXF6OG1zRmwzQ2FyTldqYUluNkRRZ3phOUdKMnVhenBfMS0NCj4gM25VX0NVWk5LeGdLaEpa
czZMSFE4NlYmcz1vMkdsbUlRbDNYUUNDQ1lHbV9qWm1oNzgyWHJzQU9lTU4xcFh5U095WHpBJmU9
DQo+ICAtIGFkZCBGaXhlczogdHJhaWxlcg0KPiANCj4gKHNvcnJ5IGZvciBkdXBsaWNhdGUhIHFl
bXUtZGV2ZWwgc2xpZGVkIG91dCBvZiBteSByZWNpcGllbnRzIGxpc3RzKS4NCj4gDQo+ICBody9y
ZW1vdGUvdmZpby11c2VyLW9iai5jIHwgNCArKy0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNl
cnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2h3L3JlbW90ZS92
ZmlvLXVzZXItb2JqLmMgYi9ody9yZW1vdGUvdmZpby11c2VyLW9iai5jDQo+IGluZGV4IGVhZThh
Nzk5ZjEuLmMwMjAzNTI5YzMgMTAwNjQ0DQo+IC0tLSBhL2h3L3JlbW90ZS92ZmlvLXVzZXItb2Jq
LmMNCj4gKysrIGIvaHcvcmVtb3RlL3ZmaW8tdXNlci1vYmouYw0KPiBAQCAtNjIwLDcgKzYyMCw3
IEBAIHN0YXRpYyB2b2lkIHZmdV9tc2l4X2lycV9zdGF0ZSh2ZnVfY3R4X3QgKnZmdV9jdHgsDQo+
IHVpbnQzMl90IHN0YXJ0LA0KPiAgICAgIFZmdU9iamVjdCAqbyA9IHZmdV9nZXRfcHJpdmF0ZSh2
ZnVfY3R4KTsNCj4gICAgICB1aW50MzJfdCB2ZWN0b3I7DQo+IA0KPiAtICAgIGZvciAodmVjdG9y
ID0gc3RhcnQ7IHZlY3RvciA8IGNvdW50OyB2ZWN0b3IrKykgew0KPiArICAgIGZvciAodmVjdG9y
ID0gc3RhcnQ7IHZlY3RvciA8IHN0YXJ0ICsgY291bnQ7IHZlY3RvcisrKSB7DQo+ICAgICAgICAg
IG1zaXhfc2V0X21hc2soby0+cGNpX2RldiwgdmVjdG9yLCBtYXNrKTsNCj4gICAgICB9DQo+ICB9
DQo+IEBAIC02MzIsNyArNjMyLDcgQEAgc3RhdGljIHZvaWQgdmZ1X21zaV9pcnFfc3RhdGUodmZ1
X2N0eF90ICp2ZnVfY3R4LA0KPiB1aW50MzJfdCBzdGFydCwNCj4gICAgICBFcnJvciAqZXJyID0g
TlVMTDsNCj4gICAgICB1aW50MzJfdCB2ZWN0b3I7DQo+IA0KPiAtICAgIGZvciAodmVjdG9yID0g
c3RhcnQ7IHZlY3RvciA8IGNvdW50OyB2ZWN0b3IrKykgew0KPiArICAgIGZvciAodmVjdG9yID0g
c3RhcnQ7IHZlY3RvciA8IHN0YXJ0ICsgY291bnQ7IHZlY3RvcisrKSB7DQo+ICAgICAgICAgIG1z
aV9zZXRfbWFzayhvLT5wY2lfZGV2LCB2ZWN0b3IsIG1hc2ssICZlcnIpOw0KPiAgICAgICAgICBp
ZiAoZXJyKSB7DQo+ICAgICAgICAgICAgICBWRlVfT0JKRUNUX0VSUk9SKG8sICJ2ZnU6ICVzOiAl
cyIsIG8tPmRldmljZSwNCj4gLS0NCj4gMi41Ni4xDQo+IA0KDQpSZXZpZXdlZC1ieTogVGhhbm9z
IE1ha2F0b3MgPHRoYW5vcy5tYWthdG9zQG51dGFuaXguY29tPg0KDQo=

