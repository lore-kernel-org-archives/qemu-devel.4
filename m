Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F68606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1hmz+XSk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi6AD-0000KX-21; Mon, 28 Dec 2026 03:33:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xi6A9-0000KN-D7
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 03:33:01 -0500
Received: from mail-northcentralusazon11012018.outbound.protection.outlook.com
 ([40.107.200.18] helo=CH5PR02CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xi6A4-0001nK-Ta
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 03:33:00 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WxwxOqNz/v1B0YriNDd3HczQfUPcvnI+Ss+xvVpr++EtkedodGE6XIV/aMeQBEBSwF5XEJXT9zWVCKoQdfPpAxZEf0/D4+AWxFadfYvruVkDoHF8YjqlhrYXZ7CSh1KPIBj1S8iXmvsd7RIEXAtE9Axxi0iDrNqfO3mZgN4H3QgX44rD4CzKwdRWj0kHzK4WRfX/V4NV5gEhoIyRWu6KN+0KHa/UrlF1xLyWaAUVE9xxiL7Bc+5OvZXfPVZh0vjcRU6cKXTE7I2HP4RJZwyR8GeeBjFx2Y1TvDx6k7DUJbl6dU3PvsNxl5llaRl+R/tiQvD09YwFyHG5ls2C3ap6ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+QZbd5kyz2Odg9UL/UK48xpskAMgF7mT7WXPy7/Vbnk=;
 b=bG0CVHMLql0Q942dXZ7zs8nVJFBOmCeBwIpzS2eQQKa0yOTzrel5fihKmsXtlMA9icLtvwn0YTTjl1nV6DAjfrSxzBZRYcKfH8Xcf7x54HywcFxpgg6ihVSyKVTT1ujvH5B3hP8ztTiwa68Th4V6Ug9lf/X0iDi+gbv+xmYa8j5i6UDCBqWx/K/7w6T8F88l9InygKE6fsfyjl0CpgO90Bd38JPA9+DleEI/26xnchopBxBQ1VEVnJNrTN4O+iiPLXv4BG7GuqPNNb+fmMryBhLNYTfGSJG3WMh5Kk6zokB+aLE2xQ9WvGSIrYvwx8nGXEXbkFLreUTOxVwY9bCHvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+QZbd5kyz2Odg9UL/UK48xpskAMgF7mT7WXPy7/Vbnk=;
 b=1hmz+XSkoBLxyyb1ysChU1V+Ol2Nfvogkhjrzk7DrvgvKJ4OicAYxuznN8zTYZ62wdixyw6XBt1srKLkoNxCjIwS+cconoauiEwYhSzBp6ui0G7uMXrygywNXoDcg/EeSC/BtnqItnx015vEnquCsZxkMzLbWbGuUDmjtuvappA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by BL4PR12MB9535.namprd12.prod.outlook.com (2603:10b6:208:591::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 28 Dec
 2026 08:27:49 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 08:27:49 +0000
Message-ID: <bb98cc6e-bc9a-4d99-8bca-763416b2bb24@amd.com>
Date: Mon, 28 Dec 2026 16:27:43 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v9 0/5] virtio-gpu: Add userptr support and ROCm
 capability
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, dmitry.osipenko@collabora.com
Cc: mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org, Ray.Huang@amd.com, alex.bennee@linaro.org
References: <20261209021901.2040375-1-honghuan@amd.com>
 <1313c8b7-d033-48d8-9a95-2d47c2e17a01@amd.com>
 <6ed3a8a5-ef0a-445f-ab8e-04a2ddf8c9dd@rsg.ci.i.u-tokyo.ac.jp>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <6ed3a8a5-ef0a-445f-ab8e-04a2ddf8c9dd@rsg.ci.i.u-tokyo.ac.jp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2P153CA0018.APCP153.PROD.OUTLOOK.COM (2603:1096:4:140::9)
 To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|BL4PR12MB9535:EE_
X-MS-Office365-Filtering-Correlation-Id: 91453ac6-ed19-4d21-1c28-08df64bc755b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261022075727099003|261022113327099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: QNQ+CrJ/V1I8f8iaM/og4C8xUeEt6DkSndZQeUDG5HDGlfj+udlw4vFJMklKnZ8wVqBCl5qON86caX81k6g71WnsgeKd/yRJt7iigY0lBaHYJQ3b7n0RXeiZC2jfbvmaMDABtAUZrUIGrIe9hNFnyWyvPasR9JTNDgPzyEN7XcFX3zlHyeHo/8fGZuzcYNUmnxVKrMW1xCEPWNy9KCu9tXcMO7bkbND0PllVIPdHaSz9IMzD/6uRNs4R/pPyb9zkB8n3wDDqkC0yKAHwtqVq8ZVFdbqn9YisUJ2MnD1iGWVvrZEEuCAFfBvGQtvxHJvZUMmCwmS3HBbNxETbSdgE9E5BCH+TE6rOEeD2sWi14Kc9cwnyUmUTXjngC6WCTkFWbxwLMy2tAp8TwI1bYRjtOuOh3fN9nqN9wxnaZvCzzmBH5IjJeCX7hptz95r1Rkyw3c9Ktp9qEkOSdtUm6AhV/mH93BKH8JRN6xY9UpJLd9NhT1VmUVMSlu8UFgz5nAy3HcHytevnn4i4HllrXDhBk/BFno0eDhF/A2q1J/nAq7ENlsLHH6hiicNy8ZVExiJIzoyUmjZosILveYmwaMHVZMrbWrQ80tkxs5ZmZZ7p51tglKBLGtlaaVAkUsO/xFJ5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261022075727099003)(261022113327099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UVRYWlM5SjFhVFg0RWFGa3NMWGpmQkhQTloyZGlFeVU3d0hYLzE1VTQ5MnlL?=
 =?utf-8?B?emFmQ3kyRHZKVlovSFVNRlV5amlPMXdBOURvN3RmeEFaS0hnSEJpZmlOZkh0?=
 =?utf-8?B?TzN1bkdoRktwaGxVdm9NTEtlbjNSUTRzMVJZY2xaYlZtZkQzandyaHNHaEpn?=
 =?utf-8?B?eERrR2J6V2pBa0hEZ3hPbENNUlNPdkYwM0ZLbllnVUpDYVpucE01Q21sRHJC?=
 =?utf-8?B?ZUFhblJrOWp4blQ2aGNWbTU1Ri96QXZhWUl3MkZIYkFSay9CMUFWekVuNFgr?=
 =?utf-8?B?ZHd4N2wvQXN1K2FJMGJ0TnRlNE1CbWhNUWZwZSt3TjVCLy9QMGJuN1hPeHBQ?=
 =?utf-8?B?clpMYzdTTmEvREJVdDFTSlJralZjdWxvSXhHK2NNVXdZOHhTUG9QUDdGWVJs?=
 =?utf-8?B?akdlTmVrV2RoVFlsTnBXYy80eFVDdmVJZ2RxTGtla3FYblFYZGppdTFVWVI1?=
 =?utf-8?B?TFpmWGEzeVg1QmN3dDcyNlNFZXRVVHM5UUpXVUpQWlc4OUJ2STRweElXRHY1?=
 =?utf-8?B?bjJNMDdKY0NZcG9KZ2RiTGU4aVMwNUlvTno4YWM2cFNSVldJMm9LZlZxNkFi?=
 =?utf-8?B?bUlrZDVBK0UzTCtacVlkUGd2aEFRcXB3NnpPRlpJd2lRamNtcmtvR2ZLM1V5?=
 =?utf-8?B?QnJNdFZqVHdqUEJqNDEva250N3VBcC8rSUsvdFNBcC9qTGNwbDBjMlNwYmZp?=
 =?utf-8?B?MFl1ZWZ4a3NZWkkzb0NZdy9HV0VyZTBXY1ZkSk4rQnE3R1ZCLzYvM2QreVU0?=
 =?utf-8?B?STVqc0t1TkdBamlvOFFMTGwyaEFzN1RUb2NqeTJnMytZcGZOK0FQcGIybzQy?=
 =?utf-8?B?VHVxZzh0RjcvNkhxQ3d3UmJlUzFXcGVJRDFUNEk3NUhWb05yV3dLZ1lxUFRK?=
 =?utf-8?B?a2dpdzFIdUYwMWF2SFJHTzZGaVAwOUcrWWhVM1VIdVdCc21ka1JZYUFTOU12?=
 =?utf-8?B?S1JXNkxtdHJYNWd1UUVxZForditJaXhvaWJkQ2oxQW51c1JRUzVHLzdOQzkw?=
 =?utf-8?B?MkUvZXl0dW5CL0tkVHByeGRqcUNDNUpBeGEzdUY2OTVvR0JGWmNVenltaW5o?=
 =?utf-8?B?aW8rNkJaZVYwTXkxcFYrMzdwNStHN3hIYWZYNTYyK3ZzVGI1SnR2VDlvRDBt?=
 =?utf-8?B?dFp0RmxEcFk3c2duMFJ6NUs4b2dvWXd5UGxWazFDWVA3MU95ZHdmV0gxRVgr?=
 =?utf-8?B?eDg2OHNSTXA2Z1RtRk5tekpSejc1MHlzOVJoMC9zVkY0TTFHYW1TVDNsbTVr?=
 =?utf-8?B?U1ZsRWFsdXh4OXRmWjdDcWd2c24zemlHQ2p0T0lwaXhIQ2xpRFRBajZJSGFR?=
 =?utf-8?B?Y3o5bEJtYVlWcG9lck1qMzYxS1Btd3JZbCt2OEFMZ0twZ0xXU0RVTkdOc1lo?=
 =?utf-8?B?aGNWdFYyQmR2Zm9qVXZlUlpWZFBCSFZabVRZU3lkUUdRVXlJZEtZM2lLWDVm?=
 =?utf-8?B?TUJQZ1ZuQ2kzbVIwa1gxTXdWVUs2S1NndEpHUUtyT2pjWXpJOHRPTzBrZW04?=
 =?utf-8?B?UW8yVFlvUUwrcGlST3V2VlFmYXQrOFI2QUdQZHhYRkN4ZVRsWk5MTFV5NmNh?=
 =?utf-8?B?VHpDUWU1R25ZbVRWM2Uxc0J0MDNhZ1RVUVdzcnFPeDhZa2ZLcG5IMU5LZFZJ?=
 =?utf-8?B?bVJiSDJOcVhCTVRHajJhWXBmaEFLc0ZCOFlVL1drM3VBRXpiZWxNYTlNZXg0?=
 =?utf-8?B?cjR5cjlPajhEK3hYdEorWW1DQU5LS2hJUkRzelJoY3ZwSU1hNTU4MDlNcU5D?=
 =?utf-8?B?TEpjbWhDejB4MFJuOTMyNEhiaTNGemkwY2pEUUp5YjFjd2N6MEZuT1JJb3hi?=
 =?utf-8?B?ZjE0SXU4bS83d3RLMml6TmxxUCtjUG9rWk52bTE4VFVVVUpFZSsvMHFucUZx?=
 =?utf-8?B?T3UrZlNWNCtNZ3hhVXZ6L3d3TTAxVGJ2SVlLSS9aWDdlbjRzRnlnbU1NcGF1?=
 =?utf-8?B?QXIxVktWRzlrdURZQXJZRW1VSTRRZHRTWHVoSjFxM1BmUllrTjVPRWlkaEdG?=
 =?utf-8?B?WUhQWmI0QmhuZHZNR2FnN1hKQWpITk5vY2ZWNkp2b1duZUV3Z3llRlREVUkv?=
 =?utf-8?B?T0FaU2hITmhBSHVPeHlOYXFSVk1nUVRoaFYyU0xtdlNldDc3STZETFJ1dEFZ?=
 =?utf-8?B?UWFxMGQ5Z2VUeGRuakNSK1h2R1lYYlJZQTI3cDYxUCtLM2UxWXdUNGlNa09J?=
 =?utf-8?B?UGhUU1FZaWhpUHBKT3FCRnMvT0tPcDI4ZDRBbUxtRDQwZnhtNlZtNklkd2RI?=
 =?utf-8?B?OFo5dUFwQ1N4UUxYNFkzTmEwZlNkQTV0dis1VlRuTGlnaFkxUldleEZseW5K?=
 =?utf-8?B?RTEyRkNVenRkeDRBeGJkQW9aV0lTNndZNW1TVUtCWURLV2drcEN3QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91453ac6-ed19-4d21-1c28-08df64bc755b
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 08:27:49.6598 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XY80oOKuF0dOSTcetJ7QVV0e8uVmAw+l77qg8sCefKFHk96xd6UERHPbYPwj8uR9Jv4bwBxtYWu9FK2qLsarAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9535
Received-SPF: pass client-ip=40.107.200.18;
 envelope-from=Honglei1.Huang@amd.com;
 helo=CH5PR02CU005.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.779,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.01, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 11:32 PM, Akihiko Odaki wrote:
> On 2026/12/16 14:23, Huang, Honglei wrote:
>>
>> Hi all,
>>
>> A soft remind, please let me know if you have any comments, I can
>> fix it then return to you after Christmas.
> 
> Hi,
> 
> Sorry for the late reply. I have one comment regarding error handling.
> 
> CTX_ATTACH_RESOURCE can fail because virglrenderer's import guard 
> rejects guest-backed IOVs without a revocation contract.
> 
> https://gitlab.freedesktop.org/virgl/virglrenderer/-/ 
> blob/3103c75cd1233587228c3c7a7c7d21e218c4582c/src/rocm/hsakmt_device.c#L275
> 
> However, even in this case, QEMU returns OK_NODATA instead of reporting 
> an error to the guest.

Thanks for the review.

I believe this is a pre-exist issue, the root cause is
virgl_renderer_ctx_attach_resource can not return the error code.

It is not just guest-backed IOVs doesn't report errors, other resources 
also return OK_NODATA when issues occur during attaching.

To address this issue maybe we need change the
virgl_renderer_ctx_attach_resource return int error code.
What's you opinion?

Regards,
Honglei


> 
> Regards,
> Akihiko Odaki
> 
>>
>> Regards,
>> Honglei
>>
>> On 12/9/2026 10:18 AM, Honglei Huang wrote:
>>> This patch series introduces enhancements to virtio-gpu to improve
>>> memory management and GPU virtualization capabilities for ROCm 
>>> (Radeon Open Compute)
>>> workloads.
>>>
>>> Usage example:
>>>    -device virtio-gpu-gl,hostmem=32G,blob=on,rocm=on
>>>
>>> The series includes:
>>>
>>> 1. Add ROCm capset ID 10, VIRTIO_GPU_F_BLOB_READONLY and
>>>    VIRTIO_GPU_BLOB_FLAG_USE_READONLY to the imported Linux headers.
>>> 2. Enable ROCm native contexts through the "rocm=on" device property.
>>> 3. Replace the qemu side 16384 entry limit with an overflow check.
>>> 4. Advertise readonly blob support on virtio-gpu-gl when virglrenderer
>>>    supports it.
>>> 5. Document ROCm native context in virtio-gpu.rst.
>>>
>>> See overall detail in virglrenderer pr [1].
>>> kernel header change patch: [2].
>>> Virtio spec change request: [3].
>>>
>>> Changes in v9:
>>> - Patch 1: merge the two linux-headers updates of v8 (Alex).
>>> - Patch 3: use g_size_checked_mul() and PRIu32 (Alex).
>>> - Patch 4: each context type handles the readonly flag in virglrenderer;
>>>    offer VIRTIO_GPU_F_BLOB_READONLY only on virtio-gpu-gl with a
>>>    virglrenderer that supports the flag(Akihiko).
>>> - Patch 5: document ROCm native context in virtio-gpu.rst (Alex).
>>>
>>> Changes in v8:
>>> - Rebase onto current master.
>>> - Patches 1, 4: generate with update-linux-headers.sh from [2] (Alex).
>>> - Patch 2: add Dmitry's Reviewed-by.
>>> - Patch 3: check entry array size overflow, not a fixed limit (Dmitry).
>>> - Patch 5: advertise readonly blobs generically (Dmitry).
>>>
>>> Changes in v7:
>>> - Replace the obsolete USE_USERPTR=0x8 / USERPTR_RDONLY=0x10 header
>>>    definitions with negotiated BLOB_READONLY feature bit 6 and
>>>    USE_READONLY=0x8.
>>> - Use ROCm capset ID 10 rather than 8.
>>> - Add readonly advertisement for the paired ROCm blob backend.
>>>
>>> Changes in v6:
>>> - Changed to RFC status
>>> - Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature flag from patch 1
>>> - Added VIRTIO_GPU_BLOB_FLAG_USERPTR_RDONLY flag to patch 1
>>>
>>> Changes in v5:
>>> - Split userptr header updates into dedicated patch (patch 1/4)
>>> - Extracted nr_entries limit removal into standalone commit (patch 2/4)
>>> - Split ROCm header updates into dedicated patch (patch 3/4)
>>> - Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature detection
>>> - Keep ROCm capability support with "rocm=on" device property (patch 
>>> 4/4)
>>> - Change corresponding commit messages, change corresponding cover 
>>> letter content
>>> - Remove RFC label
>>>
>>> Changes in v4:
>>> - Change this series to RFC
>>> - Renamed HSAKMT-related functionality to ROCm for better clarity and
>>>    alignment with the ROCm ecosystem terminology
>>> - Changed device property from "hsakmt=on" to "rocm=on"
>>> - Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
>>>    VIRTIO_GPU_FLAG_ROCM_ENABLED
>>> - Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
>>>    VIRGL_RENDERER_USE_ROCM
>>> - Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
>>>    VIRTIO_GPU_CAPSET_HSAKMT (8)
>>> - Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
>>>    another thread
>>>
>>> Changes in v3:
>>> - Renamed HSAKMT-related functionality to ROCm for better clarity and
>>>    alignment with the ROCm ecosystem terminology
>>> - Changed device property from "hsakmt=on" to "rocm=on"
>>> - Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
>>>    VIRTIO_GPU_FLAG_ROCM_ENABLED
>>> - Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
>>>    VIRGL_RENDERER_USE_ROCM
>>> - Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
>>>    VIRTIO_GPU_CAPSET_HSAKMT (8)
>>> - Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
>>>    another thread
>>>
>>> Changes in v2:
>>> - Fixed error handling bug in virtio-gpu-virgl.c where the return
>>>    value check was inverted (changed from "if (!ret)" to "if (ret != 
>>> 0)")
>>> - Added VIRGL_RENDER_USE_HSAKMT flag initialization in 
>>> virtio_gpu_virgl_init()
>>>    when HSAKMT support is enabled
>>> - Simplified blob resource creation logic by removing complex 
>>> conditional
>>>    branching for userptr vs regular blob handling
>>> - Updated commit messages to reflect bug fixes and improvements
>>> - Added references to related patches in Linux kernel, virglrenderer, 
>>> and
>>>    ROCm Runtime components for complete feature implementation tracking
>>>
>>> [1]: https://gitlab.freedesktop.org/virgl/virglrenderer/-/ 
>>> merge_requests/1708
>>> [2]: https://lore.kernel.org/all/20261202101658.1209083-1- 
>>> honghuan@amd.com/
>>> [3]: https://lore.kernel.org/virtio-comment/20261209020535.1963721-1- 
>>> honghuan@amd.com/
>>>
>>> Honglei Huang (5):
>>>    linux-headers: Update to v7.4-rc2-userptr-v11 (!UPSTREAM)
>>>    virtio-gpu: Add ROCm capability support
>>>    virtio-gpu: remove the artificial IOV mapping limit
>>>    virtio-gpu: advertise readonly blobs
>>>    docs/system: document ROCm native context for virtio-gpu
>>>
>>>   docs/system/devices/virtio/virtio-gpu.rst   | 18 ++++++++++++++++
>>>   hw/display/virtio-gpu-base.c                |  3 +++
>>>   hw/display/virtio-gpu-gl.c                  |  6 ++++++
>>>   hw/display/virtio-gpu-rutabaga.c            |  7 ++++++
>>>   hw/display/virtio-gpu-virgl.c               | 24 +++++++++++++++++++++
>>>   hw/display/virtio-gpu.c                     | 18 ++++++++++------
>>>   include/hw/virtio/virtio-gpu.h              |  6 ++++++
>>>   include/standard-headers/linux/virtio_gpu.h |  6 ++++++
>>>   8 files changed, 82 insertions(+), 6 deletions(-)
>>>
>>>
>>> base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
>>
> 


