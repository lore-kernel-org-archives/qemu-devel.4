Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93704606A337
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MDl+F/xG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgBOW-0004DO-4F; Tue, 22 Dec 2026 20:43:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xgBOT-0004DC-6T
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 20:43:53 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xgBOR-0002Gx-2q
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 20:43:52 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN10TAp1988367; Wed, 23 Dec 2026 01:43:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=RwexbN
 LM+U9bbf8Q3olc+MzsWcT5Pr6wpFmDnIzg7yw=; b=MDl+F/xGWjYsv7WNJ4Is+h
 Q1AGjWTv04nr82qtuJPOc1HuUflGqy/tfm19xNFwte+HBq1NiyAfxsMri2XGMfli
 04NRjmXsKmdIh3C7eVaS3M10yQHO6Rb+eA+RPbj4ozZEF5XwytWP/ohM5tFZI7yA
 uFxciqZ00H8La/XEJLicsHEDRDndRvNV3bw2mNvllFOOWnzs0y/qnk7XHrb+Buua
 LlEpkHyYCcHgbquEWtVL1PZQh6G78CUe5gWnmN2FqTi23A04U7/IWI7w2EhII/40
 0pVgQPWH+PgstjVDMQa9Hah+D6WfU50oy9Mi/DPLrxaNl8DUJ4Bn99ivob10nHyg
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkg3ge-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 01:43:45 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN0nIj51431474; Wed, 23 Dec 2026 01:43:45 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswthxhs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 01:43:45 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN1hiVb33227332
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 01:43:44 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4B1BE58059;
 Wed, 23 Dec 2026 01:43:44 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9900E58058;
 Wed, 23 Dec 2026 01:43:43 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 01:43:43 +0000 (GMT)
Message-ID: <d8ca7ce8-c19b-455a-8b5f-bde7afe1edb6@linux.ibm.com>
Date: Tue, 22 Dec 2026 20:43:42 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] backends/tpm: add vTPM health check ping and QMP
 interface
To: "Arisetty, Chakri" <carisett@akamai.com>,
 Chakravarthy Arisetty <arisetty@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "stefanb@linux.vnet.ibm.com" <stefanb@linux.vnet.ibm.com>,
 "armbru@redhat.com" <armbru@redhat.com>,
 "eblake@redhat.com" <eblake@redhat.com>
References: <20261217023601.32726-1-carisett@akamai.com>
 <f8919faf-6c19-495e-898c-5aac3bd2e6dc@linux.ibm.com>
 <PH0PR17MB5940ADD15438822F561409B7B427A@PH0PR17MB5940.namprd17.prod.outlook.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <PH0PR17MB5940ADD15438822F561409B7B427A@PH0PR17MB5940.namprd17.prod.outlook.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: K6DseYKl9-M8ZhIdHb2I07aVHjkXoY61
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwNSBTYWx0ZWRfX1x7YkmmDHa1+
 WUX6v62anfZr0BjEUyTl5bkCBgY+QlexGQtvL2bxmMOUmLwUm7mKQkUS5eKarPX+Yp/bOq0f9vg
 kR5VpJsZ0eXvx6OyGv0ehu/2cV/sjis=
X-Proofpoint-ORIG-GUID: mztP4_0LXsS5YftOeU66-I02_vK8RyyU
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2b2752 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=RpNjiQI2AAAA:8
 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8 a=69wJf7TsAAAA:8 a=20KFwNOVAAAA:8
 a=X7Ea-ya5AAAA:8 a=keekWzYkI8I1rAyKxxEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwNSBTYWx0ZWRfX8V2FOHdrW1Uq
 5snB62s+Tv79GZsVcq0LxFT+hzNYKWukqTuAfqtf/hnHvVtt8SLnZDUH2oQPn9vYseKzP7Ao+C7
 gA+kEPKbutkD4HaWjuKHDGApn1l1maUXFoW9fdad8Bw4s1OHDHLDeALDEfVN7bSaL9J5dY3iY+z
 EoN5DKr5NHkh9QIRRDaH6ebhYaNcHX3eSnqH4M2hoD3zWLV9gUj7+XqcWASlEI93bxvlT6Jm+To
 Cu20AY+eZeBPnxBxXQGXsxGjGohBtylYlX8G48UO0tkuK6xA478cZBicAxRPcGg1ysYdl8RlLB9
 0rgDP8cJ92bhv/veWZp2HroKVqpdYXAUQQwyScq8v/2h4OZAgetEJwKt7pWdoiMkNdTcmyqpMpb
 APRKB4fehYTIERch4pmb8x8IIkmoe8ZkBK/JMoBIsXRQxBgPZAKja2tNWBWp1bFlhTj6VrSUsLu
 BJcQBujyVYi1SHjFIKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230005
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 7:08 PM, Arisetty, Chakri wrote:
> Hi Stefan, Thanks for the feedback. To be upfront, I do not have a=20
> reproducer for a specific swtpm deadlock or an observed hang in=20
> production, and I completely agree that any real deadlocks in swtpm=20
> should be fixed at the root cause rather than
>=20
>=20
> Hi Stefan,
>=20
> Thanks for the feedback.
>=20
> To be upfront, I do not have a reproducer for a specific swtpm deadlock
> or an observed hang in production, and I completely agree that any real
> deadlocks in swtpm should be fixed at the root cause rather than masked
> with pings.
>=20
> The motivation here is observability for external management
> applications (monitoring the QEMU <-> swtpm control channel) rather than
> working around a known swtpm bug. In particular, if the swtpm process
> stays alive with its socket open=E2=80=94whether due to an unexpected sta=
ll,
> resource/CPU starvation, or blocking I/O on the backing state store=E2=80=
=94
> QEMU currently has no QMP interface to report that the channel is
> unresponsive.
>=20
> That said, I understand the reluctance to add a new CMD_PING (0x14)
> command to the swtpm control protocol without a concrete deadlock
> reproducer.

I have not seen the swtpm patches, but I don't want to introduce=20
threading there so that swtpm could respond to a ping while swtpm is=20
also processing a command.

A swtpm process can terminate/crash and for this we could check for=20
whether the swtpm process is alive with syscall 'kill' using signal 0 IF=20
we know the PID of swtpm. (In this case my main concern would be to get=20
the OS driver out of it's waiting state. The socket over which a TPM=20
command was sent should indicate the loss of the other end of the pipe=20
and QEMU could return some sort of failure response to the OS driver.)

If a swtpm process is busy processing a command we don't really know=20
whether it may be busy processing a command that takes a long time,=20
ended up in an endless loop (=3D TPM2 code bug), or just is slow because=20
it doesn't get enough cycles to process the command. So I am not sure=20
whether a ping will give insights.

We could probably take the time at which the QEMU TPM backend sent a=20
command to swtpm to show for how many milliseconds swtpm has been busy=20
processing the latest command and we could show whether swtpm is alive=20
if we can find out its PID somehow. SO_PEERCRED should work in this case=20
for the TPM emulator backend. Would this help?

>=20
> Would you prefer a different approach here=E2=80=94
>=20
> for example:
> - reusing an existing lightweight control command (if appropriate) for
>  =C2=A0 on-demand health checks, or
> - surfacing backend/data-channel timeouts or errors directly from QEMU
>  =C2=A0 via QMP without modifying swtpm?
 >
> Let me know what you think makes the most sense for upstream.
>=20
> Thanks,
> Chakri
>=20
>=20
> ------------------------------------------------------------------------
> *From: *Stefan Berger <stefanb@linux.ibm.com>
> *Date: *Monday, December 21, 2026 at 11:27=E2=80=AFAM
> *To: *Chakravarthy Arisetty <arisetty@gmail.com>; qemu-devel@nongnu.org=20
> <qemu-devel@nongnu.org>
> *Cc: *stefanb@linux.vnet.ibm.com <stefanb@linux.vnet.ibm.com>;=20
> armbru@redhat.com <armbru@redhat.com>; eblake@redhat.com=20
> <eblake@redhat.com>; Arisetty, Chakri <carisett@akamai.com>
> *Subject: *Re: [PATCH 0/2] backends/tpm: add vTPM health check ping and=20
> QMP interface
>=20
> >=20
>=20
>=20
> On 12/16/26 9:35 PM, Chakravarthy Arisetty wrote:
>  > Hi all,
>  >
>  > This series adds a lightweight health-check mechanism for QEMU's
>  > tpm-emulator backend to detect hung or unresponsive swtpm processes.
>=20
> Do you have a reproducer for a hung or unresponsive swtpm process beyond
> the things that have recently been fixed? swtpm is not supposed to
> become unresponsive (due to crash) and it would be a bug in swtpm if it
> became so unresponsive that it doesn't send responses back.
>=20
>  >
>  > Motivation
>  > ----------
>  > When an external swtpm daemon stops responding (e.g., due to a stall or
>  > deadlock), QEMU currently has no proactive way to detect the outage
>=20
> Which deadlock? I would rather fix deadlocks in swtpm if they are known
> to occur than introducing pings...
>=20
>  > over the control channel and surface it to management layers.
>  >
>  > Summary of changes
>  > ------------------
>  > Patch 1 adds CMD_PING (0x14) / PTM_PING definitions to tpm_ioctl.h,
>  > a generic tpm_backend_ping() hook, a periodic health-check timer in
>  > tpm-emulator (5s interval, 1s timeout), and stale-response draining
>  > (tpm_emulator_drain_stale_ping()) so delayed responses from a timed-out
>  > ping do not desynchronize subsequent control commands (such as
>  > CMD_SET_LOCALITY or CMD_CANCEL_TPM_CMD) when swtpm resumes.
>  >
>  > Patch 2 adds TPMHealthInfo, the on-demand query-tpm-health QMP command
>  > (returning health status and round-trip latency per backend), and the
>  > edge-triggered TPM_HEALTH_CHANGED QMP event on state transitions.
>  >
>  > Companion swtpm change
>  > ----------------------
>  > This series depends on adding CMD_PING (0x14) support to swtpm over
>  > the control channel. I will coordinate the corresponding swtpm patch
>  > in parallel.
>  >
>  > Testing
>  > -------
>  > Verified against a live swtpm-backed guest (with -smp 2 and tpm-crb)
>  > by pausing and resuming swtpm with SIGSTOP / SIGCONT:
>  > - Sending SIGSTOP triggers a PTM_PING timeout and emits
>  >=C2=A0=C2=A0=C2=A0 TPM_HEALTH_CHANGED with "healthy": false.
>  > - Sending SIGCONT recovers the channel, drains any delayed ping
>  >=C2=A0=C2=A0=C2=A0 response bytes without control-channel desynchroniza=
tion, and emits
>  >=C2=A0=C2=A0=C2=A0 TPM_HEALTH_CHANGED with "healthy": true.
>  > - Subsequent query-tpm-health calls and guest TPM commands succeed
>  >=C2=A0=C2=A0=C2=A0 without guest vCPU lockups.
>  >
>  > AI-used-for: code, docs
>  >
>  > Chakravarthy Arisetty (2):
>  >=C2=A0=C2=A0=C2=A0 backends/tpm: add PTM_PING health check over swtpm c=
ontrol channel
>  >=C2=A0=C2=A0=C2=A0 qapi/tpm: add query-tpm-health command and TPM_HEALT=
H_CHANGED event
>  >
>  >=C2=A0=C2=A0 backends/tpm/tpm_backend.c=C2=A0=C2=A0 |=C2=A0 12 +++
>  >=C2=A0=C2=A0 backends/tpm/tpm_emulator.c=C2=A0 | 193 ++++++++++++++++++=
+++++++++++++++++
>  >=C2=A0=C2=A0 backends/tpm/tpm_ioctl.h=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=
=C2=A0 2 +
>  >=C2=A0=C2=A0 include/system/tpm_backend.h |=C2=A0=C2=A0 4 +
>  >=C2=A0=C2=A0 qapi/tpm.json=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 55 ++++++++++
>  >=C2=A0=C2=A0 system/tpm.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 37 +++++++
>  >=C2=A0=C2=A0 6 files changed, 303 insertions(+)
>  >
>=20


