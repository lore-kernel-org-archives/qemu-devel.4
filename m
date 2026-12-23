Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928A4606A334
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=T5RIpwo8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgG3y-0000JI-Cc; Wed, 23 Dec 2026 01:43:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgG3s-0000Iu-SE
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 01:42:56 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgG3q-0004WB-Nw
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 01:42:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798008171; bh=gKj7L1G/G3yzK8p4NabaziqQxOWf/4wbrI/zI6ZW0wQ=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=T5RIpwo86W8sKrJ/gfYgTs3ieJ5jBnAEQNreuaeZi7BuxgDc2ciRiAmFjnwr6BhV2
 3TheEY8S7ewnjWsLRZgBzna30Z4P29iLS6i81PHz3rpK5qyO50D+H7CdkA38SIzh7i
 z0SG8h4+fBq6JPxcKq3gb34QCNi4Sz04mcd0O7QA=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 07:42:51 +0100 (CET)
X-EA-Auth: rtffX1npDx7Nj4mqZQT8WhURTjj0yAYG+tzxGC8fcPj7btMrosIvYjCnWBZNrG6ExRov4Q6INDZGY1FNfKDlV3Kxbb1LBvUx
Message-ID: <d7a8f955-adef-4148-a860-23493130a262@mailo.com>
Date: Wed, 23 Dec 2026 07:42:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] util/qemu-timer: Honor sub-ms poll timeouts on
 Darwin
Content-Language: en-US
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Mohamed Mediouni <mohamed@unpredictable.fr>, Joelle van Dyne <j@getutm.app>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
References: <20261119233451.47453-1-philmd@oss.qualcomm.com>
 <20261119233451.47453-3-philmd@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261119233451.47453-3-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20/11/26 00:34, Philippe Mathieu-DaudÃ© wrote:
> Darwin has no ppoll(2), so qemu_poll_ns() falls back to g_poll(),
> which rounds timeouts up to whole milliseconds. Sub-millisecond
> timers on QEMU_CLOCK_VIRTUAL can then fire up to 2x late:
> a 1.047 ms periodic timer was measured firing every 2.52 ms on
> the host clock.
> 
> Poll the floored millisecond timeout, then nanosleep() the
> remainder when no descriptor is ready. This avoids busy-waiting
> and the whole-ms rounding overshoot, at the cost of up to one
> millisecond of extra fd readiness latency during the final sleep.
> Clamp the millisecond timeout to INT32_MAX.
> 
> Microbenchmark on Apple Silicon M1 (period 1.047 ms, medians of
> 3 runs; median ms / CPU us per wait):
> 
>    poll ms-up (old)   2.264 / 11
>    poll ms-down       1.138 / 10  (busy-waits below 1 ms)
>    pselect ns         1.318 / 8
>    kevent ns          1.187 / 7
>    nanosleep          1.319 / 7
>    hybrid (this)      1.139 / 11
>    poll+spin          1.047 / 1038
>    mach-thread        1.317 / 9
>    kevent-timer       1.351 / 9
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   util/qemu-timer.c | 27 +++++++++++++++++++++++++++
>   1 file changed, 27 insertions(+)
> 
> diff --git a/util/qemu-timer.c b/util/qemu-timer.c
> index d93a020064fe..86a97a6403af 100644
> --- a/util/qemu-timer.c
> +++ b/util/qemu-timer.c
> @@ -342,6 +342,33 @@ int qemu_poll_ns(GPollFD *fds, guint nfds, int64_t timeout)
>           ts.tv_nsec = timeout % 1000000000LL;
>           return ppoll((struct pollfd *)fds, nfds, &ts, NULL);
>       }
> +#elif defined(__APPLE__)
> +    /*
> +     * Darwin has no ppoll(2) and g_poll() rounds the timeout up to whole
> +     * milliseconds, making sub-millisecond timers fire up to 2x late.
> +     * Poll with a truncated (floored) millisecond timeout, then sleep the
> +     * sub-millisecond remainder with nanosleep() when no descriptor is
> +     * ready, so we never busy-wait and never overshoot a full ms.
> +     */
> +    if (timeout < 0) {
> +        return g_poll(fds, nfds, -1);
> +    }
> +    if (!timeout) {
> +        return g_poll(fds, nfds, 0);
> +    } else {
> +        int64_t ms = MIN(timeout / SCALE_MS, INT32_MAX);
> +        int r = g_poll(fds, nfds, ms);
> +        if (r != 0) {
> +            return r;
> +        }
> +        if (timeout % SCALE_MS > 0) {
> +            struct timespec ts = { 0, timeout % SCALE_MS };
> +            while (nanosleep(&ts, &ts) < 0 && errno == EINTR) {
> +                /* retry with the remaining time */

Good enough with macOS 15.3 but got report this doesn't work
with macOS 26 so I will revisit.

> +            }
> +        }
> +        return 0;
> +    }
>   #else
>       return g_poll(fds, nfds, qemu_timeout_ns_to_ms(timeout));
>   #endif




