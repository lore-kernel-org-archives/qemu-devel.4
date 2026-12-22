Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF87606A33C
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=ZKk+qb0p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfx00-0001Bi-Uo; Tue, 22 Dec 2026 05:21:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xfwzz-0001BS-AD
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 05:21:39 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xfwzx-0005gs-0h
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 05:21:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797934874; bh=FGxQ8YigclKQpJcv1VXFWAlz/F06PHluUIPsdhDE8Y8=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=ZKk+qb0p5daUAM0UZJhyqp1Onc8AFbHQQhPk3eQFxrAGWc3iMWZeavW5/kHLErHF2
 rx9L68+JCMZTCQRkxYFKg8MTu+DYdca3jghriVHfAOfVEFlnpT9ODr8uLF2UgzD8LT
 XS3Fx6YZ0nymvC7rcTemRnetzt47NuIfc12nhx/g=
Received: from blackfin.pond.sub.org
 (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 347F621710;
 Tue, 22 Dec 2026 11:21:14 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 07B5421E683A; Tue, 22 Dec 2026 11:21:33 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Chakravarthy Arisetty <arisetty@gmail.com>
Cc: qemu-devel@nongnu.org,  stefanb@linux.vnet.ibm.com,  eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
Subject: Re: [PATCH 2/2] qapi/tpm: add query-tpm-health command and
 TPM_HEALTH_CHANGED event
In-Reply-To: <20261217023601.32726-3-carisett@akamai.com>
References: <20261217023601.32726-1-carisett@akamai.com>
 <20261217023601.32726-3-carisett@akamai.com>
Date: Tue, 22 Dec 2026 11:21:33 +0100
Message-ID: <87fqvpvcnm.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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

Chakravarthy Arisetty <arisetty@gmail.com> writes:

> Expose the TPM backend ping check over QMP via a new query-tpm-health
> command returning health status and round-trip latency per backend, and
> emit edge-triggered TPM_HEALTH_CHANGED events when an emulator backend
> transitions between healthy and unresponsive states.
>
> AI-used-for: code, docs
> Signed-off-by: Chakravarthy Arisetty <carisett@akamai.com>

[...]

> diff --git a/qapi/tpm.json b/qapi/tpm.json
> index 6d94be656a..5df6c943a6 100644
> --- a/qapi/tpm.json
> +++ b/qapi/tpm.json
> @@ -177,3 +177,58 @@
>  ##
>  { 'command': 'query-tpm', 'returns': ['TPMInfo'],
>    'if': 'CONFIG_TPM' }
> +
> +##
> +# @TPMHealthInfo:
> +#
> +# Health status of a TPM backend.

Please use the current style for introductions:

   ##
   # @name: introduction, best to keep it brief, but you may continue it
   #     like this if necessary.  If your text need to refer to
   #     arguments, it's almost certainly not brief introduction
   #     anymore.

Same elsewhere, not noting it again.

> +#
> +# @id: The TPM backend ID (e.g., "tpm0").
> +#
> +# @healthy: True if the TPM backend responded within timeout.
> +#
> +# @latency-ms: Round-trip ping time in milliseconds (when healthy).
> +#
> +# @error: Error description if @healthy is false.

So, @latency-ms always present when @healthy if true, and @error is
always present when @healthy is false.  Correct?

If yes, there is redundancy.

What's the use case for @latency-ms?

> +#
> +# Since: 11.3

12.0 here and below.

> +##
> +{ 'struct': 'TPMHealthInfo',
> +  'data': { 'id': 'str',
> +            'healthy': 'bool',
> +            '*latency-ms': 'int',
> +            '*error': 'str' },
> +  'if': 'CONFIG_TPM' }
> +
> +##
> +# @query-tpm-health:
> +#
> +# Actively ping all configured TPM backends and return health.
> +#
> +# @timeout-ms: Optional timeout in milliseconds (default: 1000).

What exactly does the timeout do?  Any backend that doesn't respond to
the ping within this time is considered not healthy?

> +#
> +# Returns: A list of @TPMHealthInfo objects.
> +#
> +# Since: 11.3
> +##
> +{ 'command': 'query-tpm-health',
> +  'data': { '*timeout-ms': 'int' },
> +  'returns': ['TPMHealthInfo'],
> +  'if': 'CONFIG_TPM' }
> +
> +##
> +# @TPM_HEALTH_CHANGED:
> +#
> +# Emitted when a TPM backend changes health state.
> +#
> +# @id: The TPM backend ID.
> +#
> +# @healthy: Current health state (false on timeout, true on recovery).
> +#
> +# @reason: Diagnostic message explaining the state transition.
> +#
> +# Since: 11.3
> +##
> +{ 'event': 'TPM_HEALTH_CHANGED',
> +  'data': { 'id': 'str', 'healthy': 'bool', 'reason': 'str' },
> +  'if': 'CONFIG_TPM' }

You provide an event, query pair.  We commonly do that, because a
management application can rely on the event instead of polling the
query, and still use the query to resync when it may have missed an
event during e.g. a reconnect.  Good.

However, your event provides information the query doesn't and vice
versa.  Is that a good idea?  Honest question, not a politely phrased
demand!

[...]

