Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F02D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V/TQR+Qh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xideI-0003OR-Lu; Tue, 29 Dec 2026 15:18:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xiddz-0003L3-0L
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:18:04 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xiddw-00040W-Vq
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:18:02 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTK0ebu523101; Tue, 29 Dec 2026 20:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=iBsQQU
 M81EgCehUUm9bqU7cE47hajwM70WLyTEmmcto=; b=V/TQR+QhFuceUuMRWL0vQy
 4VFhkkNxH/QTrQBQQNGDFRnP/lTCO8BsQonew044C6pu/Dz22vGduD4vuevoed9b
 MH85cIWnZZAnVBvPAhFR7VwAai+sxYpq4O1W4Fg9NnKLomYhUl68W7FytCg6reYv
 OKc9hP2/7UEF6XcR9C1UrmVdyrDA3qVmstQ37BrA+DeZ9XvepH0hgxuOV3RgMull
 vi0HvAIWzSQxjHGkk9qZcyfBtwLR7kEhH6ykuZZmpLSk4m7KK7uUKfA8g1VP4Z3n
 JC26vuZmLbrcJYsA0n5k57vXrjH/A750ydBDY7c7m0FGVFmpk/lrFzojAOGwHgdg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt533unfm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 20:17:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTJbUja2282016; Tue, 29 Dec 2026 20:17:53 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtt4g119w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 20:17:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BTKHrrq2425350
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 29 Dec 2026 20:17:53 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7440F58058;
 Tue, 29 Dec 2026 20:17:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 19B1B58057;
 Tue, 29 Dec 2026 20:17:53 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 29 Dec 2026 20:17:53 +0000 (GMT)
Message-ID: <40ef9745-2bb0-4abe-913a-6efc43caa0c0@linux.ibm.com>
Date: Tue, 29 Dec 2026 15:17:52 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] tpm: Add query-tpm-health QMP command
To: Chakravarthy Arisetty <arisetty@gmail.com>, qemu-devel@nongnu.org
Cc: stefanb@linux.vnet.ibm.com, armbru@redhat.com, eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
References: <20261225054423.7316-1-carisett@akamai.com>
 <20261225054423.7316-2-carisett@akamai.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261225054423.7316-2-carisett@akamai.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OSBTYWx0ZWRfXweND6EbOk4Dy
 2oPg5yT/TH16aotv1H6nX0zLqzsXaRdP6OhxaQKMRmtHF2jc/SXPMZ5gaFHj3VSZdL4E+GSN116
 REhTbuCS+l5kgq6L9a6gH/Ldq3AYoDP+2KDsnLIVVyzWK+32scQKSsBlZIa7bKHpbfdkTfFoF+u
 fKsCS5VeYME0XKeyRo8qPhm85LM0O3E5jLhsH+jnuzOXB8t+ZfwbG4xKwiWRPmWUjbsks6IR+Uj
 dFyzxe6nD6ip18MfHZNQmZUOXSbGDAvNf//eRjwY9FK3zpsdkB3mUVNF4RZJsongRYuf9b4yDC6
 3j1lPuFZmebYKpQF7Rxqc85pLdP101y5CHCPTPk5YnG3uLZBZsFGQkuI0vbzrw+PK00x73vtFKG
 mabsDY8MsVss5sx0JxeG0FNZEOAH8nDEQu7lo+vuxIGqdxFlgG1uKy7NEzx2hYsg6lK2pGuFFjf
 8cNsvp+qiis2MeqDqrA==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b341572 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=X7Ea-ya5AAAA:8
 a=zqKB5TJGSz3pmjvky5AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: NTRZNV4kVZORZ7FnKa_slJN3cCvEHvTi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OSBTYWx0ZWRfXwHFYPpz2+08d
 WlMNORZr0A9C2R5VNwC0IHZE9bWGufZyTE8vOq6THTzI10xIAJMFQGlpL3MurGyLrYb2lhj174G
 FqcVAmFcsgsATqKwfzLyZYKD5Ea4AhI=
X-Proofpoint-ORIG-GUID: 7fpFj19keh7O_jvrTxjOI696t5N6ZQj2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290079
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/26 12:44 AM, Chakravarthy Arisetty wrote:
> Add a query-tpm-health QMP command and a TPMBackendClass->get_health()
> callback so management layers can query TPM backend peer liveness and
> in-flight command duration on demand, without a background polling timer.
> 
> Mark the command 'allow-oob': true because a stalled TPM backend blocks
> the main loop (BQL) while handling a request, preventing regular QMP
> commands from executing during the very hang this command is meant to
> diagnose.
> 
> AI-used-for: code
> Signed-off-by: Chakravarthy Arisetty <carisett@akamai.com>
> ---
>   backends/tpm/tpm_backend.c   |  9 +++++++++
>   include/system/tpm_backend.h |  5 +++++
>   qapi/tpm.json                | 37 ++++++++++++++++++++++++++++++++++++
>   system/tpm.c                 | 16 ++++++++++++++++
>   4 files changed, 67 insertions(+)
> 
> diff --git a/backends/tpm/tpm_backend.c b/backends/tpm/tpm_backend.c
> index 8cf80043ac..61cdaa66a0 100644
> --- a/backends/tpm/tpm_backend.c
> +++ b/backends/tpm/tpm_backend.c
> @@ -204,3 +204,12 @@ static void register_types(void)
>   }
>   
>   type_init(register_types);
> +
> +void tpm_backend_get_health(TPMBackend *tb, TPMHealthInfo *info)
> +{
> +    TPMBackendClass *k = TPM_BACKEND_GET_CLASS(tb);
> +
> +    if (k->get_health) {
> +        k->get_health(tb, info);
> +    }
> +}
> diff --git a/include/system/tpm_backend.h b/include/system/tpm_backend.h
> index 01b11f629c..d6ba1dfe34 100644
> --- a/include/system/tpm_backend.h
> +++ b/include/system/tpm_backend.h
> @@ -17,6 +17,7 @@
>   #include "qemu/option.h"
>   #include "system/tpm.h"
>   #include "qapi/error.h"
> +#include "qapi/qapi-types-tpm.h"
>   
>   #ifdef CONFIG_TPM
>   
> @@ -80,6 +81,8 @@ struct TPMBackendClass {
>       TpmTypeOptions *(*get_tpm_options)(TPMBackend *t);
>   
>       void (*handle_request)(TPMBackend *s, TPMBackendCmd *cmd, Error **errp);
> +
> +    void (*get_health)(TPMBackend *tb, TPMHealthInfo *info);
>   };
>   
>   /**
> @@ -211,6 +214,8 @@ TPMInfo *tpm_backend_query_tpm(TPMBackend *s);
>   
>   TPMBackend *qemu_find_tpm_be(const char *id);
>   
> +void tpm_backend_get_health(TPMBackend *tb, TPMHealthInfo *info);
> +
>   #endif /* CONFIG_TPM */
>   
>   #endif /* TPM_BACKEND_H */
> diff --git a/qapi/tpm.json b/qapi/tpm.json
> index 6d94be656a..36a52e150f 100644
> --- a/qapi/tpm.json
> +++ b/qapi/tpm.json
> @@ -177,3 +177,40 @@
>   ##
>   { 'command': 'query-tpm', 'returns': ['TPMInfo'],
>     'if': 'CONFIG_TPM' }
> +
> +##
> +# @TPMHealthInfo:
> +#
> +# Health and activity information for a TPM backend.
> +#
> +# @id: The TPM backend ID (e.g., "tpm0").
> +#
> +# @alive: Whether the peer emulator process is alive, checked via
> +#     kill(pid, 0).  Omitted if the peer PID is unavailable (for
> +#     example, non-emulator backends or non-Linux hosts).
> +#
> +# @in-flight-ms: How long the current TPM command has been executing,
> +#     in milliseconds.  Omitted if no command is currently in flight.
> +#
> +# Since: 12.0
> +##
> +{ 'struct': 'TPMHealthInfo',
> +  'data': { 'id': 'str',
> +            '*alive': 'bool',
> +            '*in-flight-ms': 'int' },

To give the in-flight time more meaning I think it would be good to add 
the currently executing command's command code along with the following 
type of changes.

Question is whether to also support the TPM passthrough device here.

diff --git a/backends/tpm/tpm_emulator.c b/backends/tpm/tpm_emulator.c
index 0c9e32f36a..d30c49ce11 100644
--- a/backends/tpm/tpm_emulator.c
+++ b/backends/tpm/tpm_emulator.c
@@ -85,6 +85,8 @@ struct TPMEmulator {

      bool relock_storage;
      VMChangeStateEntry *vmstate;
+
+    uint32_t ordinal;  /* command currently being executed */
  };

  struct tpm_error {
@@ -186,9 +188,11 @@ static int tpm_emulator_unix_tx_bufs(TPMEmulator 
*tpm_emu,
          return -1;
      }

+    tpm_emu->ordinal = tpm_cmd_get_ordinal(in)
+
      if (selftest_done) {
          *selftest_done = false;
-        is_selftest = tpm_util_is_selftest(in, in_len);
+        is_selftest = tpm_util_is_selftest_ordinal(tpm_emu->ordinal);
      }

      ret = qio_channel_write_all(tpm_emu->data_ioc, (char *)in, in_len, 
errp);
diff --git a/backends/tpm/tpm_util.c b/backends/tpm/tpm_util.c
index e52f342933..09f95590d0 100644
--- a/backends/tpm/tpm_util.c
+++ b/backends/tpm/tpm_util.c
@@ -109,10 +109,15 @@ void tpm_util_write_fatal_error_response(uint8_t 
*out, uint32_t out_len,
      }
  }

+bool tpm_util_is_selftest_ordinal(uint32_t ordinal)
+{
+    return ordinal == TPM_ORD_ContinueSelfTest;
+}
+
  bool tpm_util_is_selftest(const uint8_t *in, uint32_t in_len)
  {
      if (in_len >= sizeof(struct tpm_req_hdr)) {
-        return tpm_cmd_get_ordinal(in) == TPM_ORD_ContinueSelfTest;
+        return tpm_util_is_selftest_ordinal(tpm_cmd_get_ordinal(in));
      }

      return false;






> +  'if': 'CONFIG_TPM' }
> +
> +##
> +# @query-tpm-health:
> +#
> +# Return health and in-flight command status for all configured TPM
> +# backends.
> +#
> +# Returns: A list of @TPMHealthInfo objects.
> +#
> +# Since: 12.0
> +##
> +{ 'command': 'query-tpm-health',
> +  'returns': ['TPMHealthInfo'],
> +  'allow-oob': true,
> +  'if': 'CONFIG_TPM' }
> diff --git a/system/tpm.c b/system/tpm.c
> index 903b29c043..bcb2bf8cb5 100644
> --- a/system/tpm.c
> +++ b/system/tpm.c
> @@ -238,3 +238,19 @@ TpmModelList *qmp_query_tpm_models(Error **errp)
>   
>       return head;
>   }
> +
> +TPMHealthInfoList *qmp_query_tpm_health(Error **errp)
> +{
> +    TPMBackend *drv;
> +    TPMHealthInfoList *head = NULL, **tail = &head;
> +
> +    QLIST_FOREACH(drv, &tpm_backends, list) {
> +        TPMHealthInfo *info = g_new0(TPMHealthInfo, 1);
> +
> +        info->id = g_strdup(drv->id);
> +        tpm_backend_get_health(drv, info);
> +        QAPI_LIST_APPEND(tail, info);
> +    }
> +
> +    return head;
> +}


