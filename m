Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE68606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gyK55L8g;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kW10KOld
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgheB-0001uX-Ko; Thu, 24 Dec 2026 07:10:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghdg-0001t1-VP
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:09:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghdc-0008Ba-1I
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:09:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798114177;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
 b=gyK55L8g8YLV5nGHtrFyVVioQ292bXdWIYTJ3Tw1ygZniqg+rQ+kdxSKHfw9LQRWCms1sG
 YrSj9IceQtlB3b2C87FsreuMiT1Wjgv27qesMXcr016A/orsDldccHZ67EoRv+TXpHGmuF
 inTuCvfNJpRVVsaeIxDQps3unQqPW+I=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-524-K4AVfaNkNSWnRQExzyZOjg-1; Thu, 24 Dec 2026 12:09:36 +0000
X-MC-Unique: K4AVfaNkNSWnRQExzyZOjg-1
X-Mimecast-MFC-AGG-ID: K4AVfaNkNSWnRQExzyZOjg_1798114175
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bb69d84053so25869695e9.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 04:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798114175; x=1798718975; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
 b=kW10KOldW4HorL4klB7OkNybTm1JMNxC7l7k2JusG6qePUmnC6oGULtoJU8CM0Jm9z
 W81ODWv+3ADtSGwTrOyAKnxYc59+PaLE0PTbOw+Fx1uoIEB7yXRm+5AHRC9KezWfvrCb
 rZRAphO8RmzE4uQsGQV+X6SELPzmOr5UnVmFa8I4Xl//IxSWNb5fVMJwisnIUJaWxpDP
 x/s/tXmHEWbz10CKwt4tZsvt1WtiCW0LQXbI1N/Wn5b8+lhpYDwQEYHlbcso8yQNhnHz
 xbhQuoPjCeYY5/LLcOZdfoli7MjjL9gPJh/LL453pr7uzKOXOpYRRpfYlkf0nJNzyvDS
 EUOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114175; x=1798718975;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
 b=xU1Jwsiy+3Syd3vOEF/uRLEoP8GoHUomNEJeZIIYicjbs/cI52mEKnAzgexW8KngZF
 w9lLTtx0002K1Z/9kBc8A/t3qxtHFJKNplb0Owp2hgHGpbFxN5mIn7YVrmz0++ccVlMd
 tgnSKx4IG19Flrvt0n2YwSA197W3cvpbsDthGTyEJlbJ/gquvBQ3zStLhOAAKrUS3FE7
 wElsDIchvvraATV7+PG3iRSudP8vHIqZqHMjvk3PJnedUavgW4J/SDcDmBZ1/ItScKIs
 CKHOsKHEhQminHiOJx7k0ufjwgZCq/MgvDfpR8gjkTOYzEmbYOadFRlZF4y1w7qAKM5l
 Ielw==
X-Gm-Message-State: AB4q+uFj8gZorkDsgVeJ++uBoBjqRIrg9oR12E8P0lwXj02/tPjmqXcW
 YW1nHVF9UFOuGUaIW4u+b1+NeJ9tsPAPyDOk9rSkInh4EHAGIvwFS9FEYmKQrfIRtLhA+x9/7jk
 4RssxgWXccOmvezIVIWvH8lw0OPkl892JJ/10w9FinUsYTfJ+t0k/AIPH
X-Gm-Gg: AZFdTZdliGH3TlajyvromreAnxY22mKmuBZt6BTq9TRdc1UwDdqltT9C6mhlSjefoQ8
 M+DgDBW6avWvbTBo7VRFVp9c6u5KkDV5R7Oeki3clBdrysmOVKnX6B2YJ8eED8nCq8tQRedDus6
 l5O1/N5jFkOjw3QyH/DutuBDVdKyk/Z1CotLOgFecjzFSAIciqmO/YCKZXrAPJERlG0gClTaODW
 f3wrlXr/p0W7B/OXBiiDtuLES0hlSPz91bgfPhT/K3aq3FXOdt/aLXfIfcTNnrCPmHsXIdicakN
 ATRFs/H990M8Fdn23IY52rMZkM2pwH+SmGYj6hWrhsod3YkhFW1HHfnsjPfR0oiGOj0lp0SfltR
 8gcJCJ2pB3wxYdyCSq8uxbWvcyBORZIL6S27BXRSCNT73FwfY4FjVclcsdRG49wP8lVaaBlOuxT
 X7RnBSaXRNqiVqpYyNqxi76p9q0Q==
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id
 5b1f17b1804b1-4bdcf8c0371mr128936725e9.12.1798114175093; 
 Thu, 24 Dec 2026 04:09:35 -0800 (PST)
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id
 5b1f17b1804b1-4bdcf8c0371mr128936415e9.12.1798114174675; 
 Thu, 24 Dec 2026 04:09:34 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm33630605f8f.12.2026.12.24.04.09.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 04:09:34 -0800 (PST)
Message-ID: <57d275a1-a62e-4c15-8ccd-be22bda4e7a7@redhat.com>
Date: Thu, 24 Dec 2026 13:09:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 19/21] qmp: add query-cpu-props-info command
To: Markus Armbruster <armbru@redhat.com>,
 Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com, eric.auger.pro@gmail.com,
 richard.henderson@linaro.org, pbonzini@redhat.com, philmd@oss.qualcomm.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-20-khushit.shah@nutanix.com>
 <87o6atfgkj.fsf@pond.sub.org>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <87o6atfgkj.fsf@pond.sub.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 1:47 PM, Markus Armbruster wrote:
> Khushit Shah <khushit.shah@nutanix.com> writes:
> 
>> Introduce the 'query-cpu-props-info' QMP command. For each CPU model
>> property, it reports the type (boolean or number) and the set of values
>> supported under the active accelerator, host and machine state.
> 
> This is an introspection interface.  I'd like to understand how it
> relates to existing introspection interfaces like QAPI/QMP and QOM
> introspection.  Statement, not a question for you.  Questions are
> further down :)
> 
>> This helps the management stack to discover which values are supported
>> for a given CPU property. This is especially important for non-boolean
>> properties, where knowing that the host has value 'x' does not
>> inherently reveal the full range of valid values supported on the host.
>> For example, an Arm host with CTR_EL0.L1Ip=3 (PIPT) also allows 2
>> (VIPT) but a host with CTR_EL0.L1Ip=2 does not allow CTR_EL0.L1Ip=3
>> for a guest. Note that the returned values are per-property only, not
>> every valid combinations of the property values are supported. For
>> example, on x86, vmx=off and VMX sub-features like vmx-mbec=on is not a
>> valid combination, and on Arm, something like SVE=off and some SVE
>> related ZFR0 fields being non-zero is not valid.
> 
> To make sense of this, I had to refer back to the cover letter, which
> has example output for the new command:
> 
>         {
>             "name": "SYSREG_ID_AA64ISAR0_EL1_AES",
>             "supported-values": [
>                 { "min": 2, "max": 2 },
>                 { "min": 1, "max": 1 },
>                 { "min": 0, "max": 0 }
>             ],
>             "type": "number"
>         },
>         {
>             "name": "sve",
>             "supported-values": [ true, false ],
>             "type": "boolean"
>         }
> 
> Please consider repeating the example in the commit message or even the
> QAPI schema.
> 
> The example doesn't show the exact command invocation.  Peeking ahead, I
> see the command doesn't take arguments.  The commit message says it
> reports "for each CPU model property".  The QAPI schema doc comment is a
> bit more verbose:
> 
>     # Return information about the CPU model properties.  For each
>     # property it reports the values supported under the active
>     # accelerator, host and machine state.
>     #
>     # The supported values are relative to current CPU and machine state,
>     # changing CPU options or machine options will affect the supported
>     # values.
> 
> What is the "current CPU"?  QMP has no concept of a current CPU.  What
> if the machine has more than one?  What if it has different ones?  How
> would I get information on all of them?
> 
>> For numerical properties, the supported values are expressed as a list
>> of inclusive {min, max} ranges. For boolean properties, they are
>> represented as a list of true/false values.
> 
> Further up, you justified the command: "This helps the management stack
> to discover which values are supported for a given CPU property", and
> also clarified that supported means "supported under the active
> accelerator, host and machine state."
> 
> But then you wrote that "the returned values are per-property only, not
> every valid combinations of the property values are supported".  So, you
> can't actually discover which values *are* supported in the current
> state, but only which values *may be*.  Now, this may still satisfy the
> needs of management applications.  To be reasonably confident it does,
> we need to understand them.  Can you give me *concrete* use cases?
> 
> Once I understand the problem this command solves, I will review its
> QAPI schema.

I do agree with Markus on the fact we need an example of invocation. Logically this only applies to arm host model and named vcpu models.

I think you should also clearly output the info about whether a property is writable.

The command gives theoretical values a property can take given the host you are running on, without checking other properties which may forbid some of those values. So anyway this is an incomplete check. But still useful. The only reliable check is the cpu expansion where all the props are tried against the scratch vcpu, validated against qemu code and KVM code.

Thanks

Eric
> 
>> The command and its return types (CpuPropertyType, CpuPropertyInfo and
>> friends) are defined in qapi/machine.json rather than an Arm-specific
>> schema, since the concept applies to other targets (e.g. x86, RISC-V)
>> too. Targets that do not implement it return an error.
>> (The following commit implements the command for Arm KVM.)
>>
>> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> 


