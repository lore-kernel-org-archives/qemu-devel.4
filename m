Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B92606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bFT4unUu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N2k1b5nf;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bFT4unUu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N2k1b5nf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg2xw-0003FF-MR; Tue, 22 Dec 2026 11:43:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xg2xt-0003Ex-7F
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:43:53 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xg2xr-0001iw-6o
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:43:52 -0500
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 5EFEC2279F;
 Tue, 22 Dec 2026 16:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797957823; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xs2rPLkAaZPOtTTbabo4sDrNr3YaTadnBWHXxQHP6EM=;
 b=bFT4unUuqAQ4qRH+rQ1hkgMPNu+gScGF9K/ksWwtCa+MLbWCK0Wq2LujyxkpOywPegVSrv
 a3rxTUdAUtmPDy2/KdM6aCEwTqq97XOTZv96iHtnHJjm5SRpOy/B66pLgL8Zkz+rD0sS42
 HSaewWcBD8HCd/PE66l0uMrXtnEMgf0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797957823;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xs2rPLkAaZPOtTTbabo4sDrNr3YaTadnBWHXxQHP6EM=;
 b=N2k1b5nfUTH2v0EpPFnyyMRI1GAw5V8Zws29fGAE0o3z4L8Z5HrHnm1iCAYY995Lx/k8w8
 rGnE4P91wXVx2pDw==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=bFT4unUu;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=N2k1b5nf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797957823; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xs2rPLkAaZPOtTTbabo4sDrNr3YaTadnBWHXxQHP6EM=;
 b=bFT4unUuqAQ4qRH+rQ1hkgMPNu+gScGF9K/ksWwtCa+MLbWCK0Wq2LujyxkpOywPegVSrv
 a3rxTUdAUtmPDy2/KdM6aCEwTqq97XOTZv96iHtnHJjm5SRpOy/B66pLgL8Zkz+rD0sS42
 HSaewWcBD8HCd/PE66l0uMrXtnEMgf0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797957823;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xs2rPLkAaZPOtTTbabo4sDrNr3YaTadnBWHXxQHP6EM=;
 b=N2k1b5nfUTH2v0EpPFnyyMRI1GAw5V8Zws29fGAE0o3z4L8Z5HrHnm1iCAYY995Lx/k8w8
 rGnE4P91wXVx2pDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7B74E1339F;
 Tue, 22 Dec 2026 16:43:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id DT2hBb2oKmvobAAAD6G6ig
 (envelope-from <farosas@suse.de>); Tue, 22 Dec 2026 16:43:41 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 1/5] tests/migration-stress: Fix stress.c loop
In-Reply-To: <ayqOYMx9LoBLSFW9@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126214704.3108327-1-farosas@suse.de>
 <20261126214704.3108327-2-farosas@suse.de>
 <ayqOYMx9LoBLSFW9@zhexu-thinkpadt14gen5.rmtcaon.csb>
Date: Tue, 22 Dec 2026 13:43:39 -0300
Message-ID: <87bj6dp8p0.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_TWO(0.00)[2];
 TO_DN_SOME(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Rspamd-Queue-Id: 5EFEC2279F
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:1;
 envelope-from=farosas@suse.de; helo=smtp-out1.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Peter Xu <peterx@redhat.com> writes:

> On Thu, Nov 26, 2026 at 06:47:00PM -0300, Fabiano Rosas wrote:
>> The stress.c loop is touching memory out of bounds. The inner loop
>> variable 'k' is lagging 8 bytes behind the pointers doing the actual
>> XOR operation:
>> 
>>   for (j = 0; j < pagesPerMB; j++) {
>>       dataptr = data;
>>       for (k = 0; k < RAM_PAGE_SIZE; k += sizeof(long long)) {
>>           ramptr += sizeof(long long);
>>           dataptr += sizeof(long long);
>>           *(unsigned long long *)ramptr ^= *(unsigned long long *)dataptr;
>>       }
>>   }
>> 
>> I ran into this while tweaking the amount of memory necessary for
>> running the VM with the stress initrd.
>
> What did you ran into?  It seems like the xor can happen at ending of the
> memory boundary, which means corrupting the few bytes right after end of
> ramptr when at the last page only.  But not sure if that's what is being
> discussed.
>

Sorry, this series has been parked for a while and I didn't write a good
enough commit message to begin with. The issue is that this code runs as
PID 1 and the guest crashes when it touches unmapped memory.

>> 
>> Rewrite the loop without manual pointer arithmetic, use more easily
>> identifiable patterns and isolate it in an inlined function.
>> 
>> Signed-off-by: Fabiano Rosas <farosas@suse.de>
>> ---
>>  tests/migration-stress/stress.c | 39 ++++++++++++++++++++-------------
>>  1 file changed, 24 insertions(+), 15 deletions(-)
>> 
>> diff --git a/tests/migration-stress/stress.c b/tests/migration-stress/stress.c
>> index 88acf8dc257..44db4bef8f0 100644
>> --- a/tests/migration-stress/stress.c
>> +++ b/tests/migration-stress/stress.c
>> @@ -156,14 +156,31 @@ static unsigned long long now(void)
>>      return (tv.tv_sec * 1000ull) + (tv.tv_usec / 1000ull);
>>  }
>>  
>> +static inline void xor_1M(void *ram_start, void *data_page)
>> +{
>> +    unsigned long long *addr, *data;
>> +    int i, j, pages_per_mb = RAM_PAGE_SIZE >> 4;
>
> Assuming it's always 4K?  Why not keep the old?
>

Ah, I assumed no one is going to change RAM_PAGE_SIZE. But I can keep
the old way.

>> +    int n = RAM_PAGE_SIZE / sizeof(unsigned long long);
>> +
>> +    addr = ram_start;
>> +
>> +    for (i = 0; i < pages_per_mb; i++) {
>> +        data = data_page;
>> +        j = n;
>> +
>> +        while (j--) {
>> +            *addr ^= *data;
>> +            addr++;
>> +            data++;
>> +        }
>> +    }
>> +}
>> +
>>  static void stressone(unsigned long long ramsizeMB)
>>  {
>> -    size_t pagesPerMB = 1024 * 1024 / RAM_PAGE_SIZE;
>>      g_autofree char *ram = g_malloc(ramsizeMB * 1024 * 1024);
>> -    char *ramptr;
>> -    size_t i, j, k;
>> +    size_t i;
>>      g_autofree char *data = g_malloc(RAM_PAGE_SIZE);
>> -    char *dataptr;
>>      size_t nMB = 0;
>>      unsigned long long before, after;
>>  
>> @@ -181,17 +198,9 @@ static void stressone(unsigned long long ramsizeMB)
>>      before = now();
>>  
>>      while (1) {
>> -
>> -        ramptr = ram;
>> -        for (i = 0; i < ramsizeMB; i++, nMB++) {
>> -            for (j = 0; j < pagesPerMB; j++) {
>> -                dataptr = data;
>> -                for (k = 0; k < RAM_PAGE_SIZE; k += sizeof(long long)) {
>> -                    ramptr += sizeof(long long);
>> -                    dataptr += sizeof(long long);
>> -                    *(unsigned long long *)ramptr ^= *(unsigned long long *)dataptr;
>> -                }
>> -            }
>> +        for (i = 0; i < ramsizeMB; i++) {
>> +            xor_1M(ram, data);
>
> May need to pass in ram + nMB*1MB or it only touches the 1st chunk?
>

Of course. I probably didn't retest after moving that part into a
function. =/

> Personally I think the old code is fine, but maybe we need to fix the xor
> line to be upper the two "+="s or it's a bug?
>

Yes, I believe so. I'll do a minimal fix.

Thanks!

>> +            nMB++;
>>  
>>              if (nMB == 1024) {
>>                  after = now();
>> -- 
>> 2.53.0
>> 

