Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCA2606A685
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 03:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=kHksfdmu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj769-0000PB-Aq; Wed, 30 Dec 2026 22:45:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xj768-0000Om-AT; Wed, 30 Dec 2026 22:45:04 -0500
Received: from mail-koreacentralazolkn19013080.outbound.protection.outlook.com
 ([52.103.74.80] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xj766-0000I6-HF; Wed, 30 Dec 2026 22:45:04 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xTcL4++8/fcSK4PL338Cu5p+4Dvo6hNrtRT17bt2zN2qYaeMkCdCpbpa3a/BOzJHDuoyq4K3jnqq5vwy0E0tZbt2vwjpqgfWtNmfkaekoHlP5960lDSjVodWI4+bMUtOlIU6o44BZ9YLUOrP5+/hce7RTth9hAChyCySSYnCRgZcYfDHT6TXCPK2LrD1zNz+0VhJ/JKI9liH/+BxUOE8oSiUNR3Zm44eV85Y8bfnPG47N0gJXPDaf6UybihhTUGPVbjEcJTW4jnwH7Rd4dAjttZU5XrzYiLNHreLEfMR9lpmiuRH7Sg9x5K936oQY5XoynCPxq+Use9Mdgm1KgFH1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dCTOPbUKeFMunDRCpWSGMnfeRO+v88hcyFhBH2JoEr4=;
 b=OV92Nw4m9i1ZNuOGU4esBMjrdWdBAwEjhQJe3++EENH6gOLSkjhMytw1rIOa7AAg4W1Fod9kLAfhWVjszlszVIM7G0FoMCN8uy6GujJxQVW1zzFF2uRyB8IrrEEwzH+9UenyCLpaoRLfv63i05Ru9iCjp1mWFzjXj07yDVwT2t391NhqvnnolVtaqVDE2KO18dOCkBpugtHF4CSaVSc6lpRGgNM2PY7SOHD8uO0ez4qer5O4xQK7ahxlgz5B7qP8SyylLhtprWkYTpuGLvcRasgwP4xkbOlC+MxG0bwCKldoA7wNLreCDS12up3x4I/3gPHJpN6mp1HOOcg1q02vFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dCTOPbUKeFMunDRCpWSGMnfeRO+v88hcyFhBH2JoEr4=;
 b=kHksfdmuNYobtd03FtaNMP6vmZq89026KmIlYKUtTYo02U4LkeOfFeqf+b5Kj4erhp6T2JS4/wzwnQ/PKUTHPc856NPJKP6EVwn9ZTAR2WraX2Zoto2UneWFev6DXIe0BynQMBWx6pi5QniS0FYJ8VaT3WVapfEi3BBwnzGyJ28vKLKLNrPEZDx+sy+NwT7EoOfY2lfAsGSgLN0DJ0t2napdMzbsf0Ww1WhMJhcgdRTUU3BNnz/EIXBJnjS6e14qbUkZnPxI0DUSozYLM3tiZ7RFP2RWW1rXELHst9UEJgXshrxZ7jG2mIGIGshq/sLLYg6ygXF4LmNW9FT5AlC4ew==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by OS8PR04MB8203.apcprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 03:39:52 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%6]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 03:39:52 +0000
Message-ID: <TYZPR04MB749107275C331681277EBCB3F32FA@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Thu, 31 Dec 2026 11:39:47 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: Fix STCE enable check in
 write_henvcfgh()
To: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
 <fd2064e8ae26faf1f6d575efef039b9b25c26cc5.1798585424.git.zhengxiuyuan3@gmail.com>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <fd2064e8ae26faf1f6d575efef039b9b25c26cc5.1798585424.git.zhengxiuyuan3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2PR01CA0190.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::11) To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID: <11e16c8b-803f-4646-82cc-d2c3f4fc002f@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|OS8PR04MB8203:EE_
X-MS-PublicTrafficType: Email
client-request-id: a196132a-bb11-4042-b41f-0e9e041fcf0d
request-id: 7abf0b07-2773-4ab6-bd03-08df66efba01
X-MS-Office365-Filtering-Correlation-Id: 7abf0b07-2773-4ab6-bd03-08df66efba01
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|15080799012|25010399006|4140399003|19101099003|23021999003|5072599009|6090799003|8060799015|12121999013|24121999003|22091999003|41001999006|19110799012|261223233016899003|40105399003|52005399003|440099028|3412199025|10035399007;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?WkszVE9sakl2d0NBNk1HQjhFU2N6RGpDS0pKWnNMSmdaQmJGYSt4MW11SThX?=
 =?utf-8?B?M3RUVXByV2hvMzZUY1JGb2JJcDBQdnV3aHdNSHhVMCtZcUlQQmtXUjNPYnl4?=
 =?utf-8?B?UDFXSHJxbHRmNzJnc3A4d3psenl3cVBvT1hqZE5meHpNbXRtTm5qcmFnM0ty?=
 =?utf-8?B?Z1Jva1g4TVRkRFJESzhZak1ONXRpU2E2RkpiRzlycVRRR1BOSUxWdWljaWV5?=
 =?utf-8?B?Nzg1LzdnQ2l1M1NQL0plckwzUS9uUlJ0N09tSWZDbEdIRzVTSjNkMDB3RTJm?=
 =?utf-8?B?dXpQZ3RSNjJDazVTOHFyU3NaanJXKzZncXlySkp5U25VT0pnZ21MeS9lU3po?=
 =?utf-8?B?MDRGZzY1RkpUakp4bjdta1RIRk1RMytBRWw1eVFza0d0Y1Z6K0FrTlBOMHZW?=
 =?utf-8?B?R0pyVzJhRUoyNnpESm9HS2crdnlySHREK0VMd3AzblVzWUw1NzRmb1FmRVVU?=
 =?utf-8?B?Vk9yVmV2cjZ4SWc0MDUzTTdPN1ZiSDJXUStmTzljZFJ6bFBUa2R3cE45WFJ0?=
 =?utf-8?B?RmhHVzZJdGt0R2k0M2tSTFlyYm80aGxlcmMwM29ZbGVaNnB3MnI3U1JiOWZu?=
 =?utf-8?B?UDdHcjdUOFU3aHZsVSttYW1ka2ZmNXNad2pUQndiSDNjeEZUZVhrM0tlNTBn?=
 =?utf-8?B?R2NwSEliR2ZiNDd3QVZqWmhMY0dqb1lTTE82RTJ5S3Q4VWFUTExidWxoSHp2?=
 =?utf-8?B?YnV5aEcwblZwWm81U05oSnVGQ0Vad3RMZktxdHE1NHFUbExXWHpkTDNVODBH?=
 =?utf-8?B?UW5VOXFwRVExN1BuN0JNN2t2N0phTmV4Ri8xajJ0QUlYQXptTFQyOW5FSWhN?=
 =?utf-8?B?NGlFYy9CZWo2YW5YZGlIbVY3RU5KbEhNZ1VqT2p5ODc0WHdzdTFJaFYrdHV5?=
 =?utf-8?B?L2o5cnlZRGRhZ1Ftd0pRMVBnK004UVRkbWFhL0JlOVA2akVwNDVRR1pSQjZS?=
 =?utf-8?B?WURvdG4wYW40aEtKalRIdE5tN01lK3hUNkllVlVtRjRCek83UWlpR1ZMOXhp?=
 =?utf-8?B?K09tcWdFZEduU2RvUW9hUXg5ZFQ1Q25nZUZ2aVlJaStPeExwczdlMCtJTkxv?=
 =?utf-8?B?S0dxYVhuRkpwOHFzOHVFaU81dmNocU15MXV3MGgvMDRpeWxHSkhVWm0zb3Va?=
 =?utf-8?B?NWlNcXhFb1JPSjRILzlsTElDeVlmK0htcnZHeFlWUTJwWkxtNjh3SU5QWENX?=
 =?utf-8?B?T0JHSUoxN0lIaU1KTTB3V1F2UTFwckVvMGVNaURWQ0JqWGszU0ExeFovSVFT?=
 =?utf-8?B?MXRDQ2RINDBrb0UzRDZCNzU3YVplcWlIcjc4cm1keGs1QVp3WHpaaFQwYVl3?=
 =?utf-8?B?QUthZFc2MEJndWxQYTRhRDlYbVJxNjdHNVlMQzVKeGNlNldkUDMyRUVHSWdk?=
 =?utf-8?B?dkdFSFJVZmlsVldhKzVLWjlTaUNEWUorRUJCQm41VkcxbXd2enJNNzMrZnQ4?=
 =?utf-8?B?Y2hTOHM0TjBHd2VPbEtZOWFuWk5HK2p2UEppdDBRPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c1pROEFXQWNnNWtMUW1WNVZmZUh0bHJjZjN0ejFPOTlqcTFNc3BpQmdDRk9U?=
 =?utf-8?B?RGxhbHdnWGdoR2l0UFU1elJLMzhlSjA3WGU2bjFTaTNSKzJoc05LeXJ2K21B?=
 =?utf-8?B?SFJ6S2tjZGN0U01hSnZyZXFYYjJWVXp5RzlBUmZYdjlHMWRCenJwTTNheFpO?=
 =?utf-8?B?UkJXSDkxTnpvTFBPOVVzc0JLaDlqQ0VUR1lYS2szQ0h2Q3lGa3l4RVZlREhO?=
 =?utf-8?B?eVVpdnVyZ085dXNoZUJFc0F6cktoMVFtVllhTVJZQ1BPRWN4UEpDZHlvakhF?=
 =?utf-8?B?MG9VVVFWOWwrY2NISUNrcEQvZ0Mxb2FBNTJKQkM2TVBaMFhvR0hrdldvQm5j?=
 =?utf-8?B?L1Y5anZFZVZUNUxOOWJTTFlUT2dCeEkzWHROMkpIbXhjMGhUV01tUjY0UDdQ?=
 =?utf-8?B?Y25MeDdkakl3T0dlQnUwNWN2N2lyVmpYbHlQV0UvenBPa2FKR0lqa2ErQnd5?=
 =?utf-8?B?cXU0K3RJYWZHcGJ6Y01DK3VTVDk2QXRiTWVFNWpkK1BiaVZGUGUrOHRmUFJa?=
 =?utf-8?B?OE1PbTQ3SmlUOWs3V1krZS9PbGU3QU5lMWVoYVRtaHJuNnppc3dqTll3NERs?=
 =?utf-8?B?NDVjdnI5bm1XaHI5K3RxdkdJZkc2c00wUFIvdlF3SE5LZXVKcFlmczBEMkY2?=
 =?utf-8?B?MU5VcnJObmFabnpGTkdrZHpkSE1KUjdLbFFMb2lCY2wySGhKUVlVQk5RUkhD?=
 =?utf-8?B?cGN2Zno1REM1M0pJRVJiemw1aUpvZHdzZllSTFVOUlU4dnMwakVzQW52K3Y5?=
 =?utf-8?B?QzVEbHRZZThmTzllZ3lBN0NNdldFM1VDWVFuamlCMkZoUU1nOWtKc3hFQU90?=
 =?utf-8?B?YnFpVTVxTXlqU2hBRjV0WE5WK0dEaENYY3BlTS9Wb1g1SGE5eDUzZXFZTEtE?=
 =?utf-8?B?dFBTQ3AvVnN2Z2YwdDhiOEVDWks3bE1jWlgrdmQva3hZZWVZS3NsVTcycUZh?=
 =?utf-8?B?MDBTZWhTVFAvV0ZVV3AwMTdESTExQmtTVDZvekpQelBIc1dqWitwMVRCVGtD?=
 =?utf-8?B?SkVRUTNkeHBSOTdFdDl5NWZlejdVbHdTdnR1MnFBKzhhQUF0a2o3b3VMMVBJ?=
 =?utf-8?B?VVY1Wk9peU9DWkN1V0ZCL1hBazRKY041L1EvN09vb3lFbkx5YmFYNjBDanRm?=
 =?utf-8?B?bzBjUlRmL1hlSG1VeU1tMVBzMnhsKzAvcXZzaEtFUzdySXlBbjR4Tm5YNlRN?=
 =?utf-8?B?VXZkaEg1d3BFTmNCUzMxTDdqekZCRGVjck1TNExUSk1wWVMwdko1VXd3bnpM?=
 =?utf-8?B?Z3k2aldiaVAyd0hJekhabGZSb2VqaC9EMVFzVEIyakVxd09LZitaQVBIUDdw?=
 =?utf-8?B?aGY2Y2RqdUF4cWpOalY4WDQrUUppTkVLM3RrZ0xFN0hGSkFCM3F4cTl0dDEx?=
 =?utf-8?B?RUx2UWtxTGtyeXlabS9FOVNZUWRhaW5sZ2Y0eTNONmxXajdSSnQ1Z0x0dC94?=
 =?utf-8?B?ZmdmOEFzeEJERDZKNlRKMFRCQVZKN2Q1YStXbWl1T09YaXp1cGMxMXZBQXc1?=
 =?utf-8?B?cmdkaEtwN2JXR3dlUFpxWTdLeWZpdElWNGJmU2RHM0JHRlp4QnVEVFpuN2dC?=
 =?utf-8?B?NmV6Q2VYeHIyeWdmQUVsQUZFSk96T1pEVzREeFBhcjNlSkZIT2JrTXM3NkV0?=
 =?utf-8?B?YURjNHlpeVhXdjhlc2tpalRrbzZoUy9DRURyZTFCcGZ2UnNIZ05BZy9XSGhE?=
 =?utf-8?B?ZjV0a0pQMVNGWFpUa0l4WjJ0OVZESTdTRTRWMk1WVDRNakxocUllajFEMXJ2?=
 =?utf-8?B?VmhhR083MnRKQVJSVzgzU0xtMzZpSk1BUUN4cGkyNnQ1bG90OGoweVFYMGZR?=
 =?utf-8?B?c3pHbDdYRExMMS9XaGhUaWxHVFBIRFhlU2pqNllPbGxpMHFYWUxUSUZsbEMw?=
 =?utf-8?Q?g92XWxzg5JoE9?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 7abf0b07-2773-4ab6-bd03-08df66efba01
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 03:39:52.3098 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS8PR04MB8203
Received-SPF: pass client-ip=52.103.74.80; envelope-from=nutty.liu@hotmail.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/30/2026 7:37 AM, Xiuyuan Zheng wrote:
> On RV32, henvcfg.STCE is accessed through bit 31 of henvcfgh,
> while HENVCFG_STCE represents bit 63 of the full register.
>
> write_henvcfgh() correctly uses the shifted value valh to detect
> STCE changes, but uses the unshifted value val when notifying
> riscv_timer_stce_changed(). Consequently, the enable argument is
> always false, preventing the VS timer from being armed when STCE
> is set.
>
> Use valh for the enable check, consistent with write_menvcfgh().
>
> Fixes: dff5f515409f ("target/riscv: Enable/Disable S/VS-mode Timer when STCE bit is changed")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5146
> Cc: qemu-stable@nongnu.org
> AI-used-for: code
> Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
>   target/riscv/tcg/csr.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index c6e63d6..fcb6e21 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -3789,7 +3789,7 @@ static RISCVException write_henvcfgh(CPURISCVState *env, int csrno,
>       }
>   
>       if (stce_changed) {
> -        riscv_timer_stce_changed(env, false, !!(val & HENVCFG_STCE));
> +        riscv_timer_stce_changed(env, false, !!(valh & HENVCFG_STCE));
>       }
>   
>       return RISCV_EXCP_NONE;
>

