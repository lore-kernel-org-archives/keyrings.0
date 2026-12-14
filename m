Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217468;
	b=2nnpAIck7iNUWF5NbiXWLN/gcWtWDC8CvQZflqRGe3z473XN8NptCOjog4scD3t2AM9+
	 B6W6jnspK3JPtUTV6N9C69agC8MG/zXB/rkTGF4QZIDNDrlN5+ILVkhS1H/nqvLgH3Yst
	 dTm9k86EoZ986t9BPU/8zgV2Na2bx91CdSzhGvciw3SnHmORv2lboWh/mLeQhOAfokn2d
	 uimcQyS9rUFLH4rNuVC9StTYQanfZHhj4vlIk7T+Ia6THhO3hRIP7btmkaedTCSfuYsUC
	 AEsZzUjTAZfiwZbMaMdWnsAhGfqgMlyDkwPONeq92aCYGAS3RMT4jVGL/0P9R6zd5wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217468;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bGt3w+98suaqslsH64WR3UDMkGJZAsM53cB3RK3T7b8=;
	b=T5xdeOSYc4XMOKFkZxeDgDto9SP/+2NKOZ1bakhllA8Au+sPouMPmAQGc9xdnMmsbFwW
	 7Qsempf5NbT2lM99jOj0qWgtbLwC5Yf/uev/iQHIlLdHiQ4iyZ7h5PtdBdCysc3vDI9em
	 FaOy7FJtvMBO66Q6VqRtTSTXy2QyxOLPeH2Gfahjv5fTQ89jIBKQxQYhiRfb4r90TxlV0
	 yFJq8D5ZOM6gBXjKuLCYSmbI2pFhTQLUUU3lYzBhrChYbiymBt7chOASY9gCgGOHPrfG1
	 xxRDnjHzE13taLTVU6bNmJ0Yeu66g4m3R9Db+TqwEsTSYAXY4H+WymWU+finNlX3PtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUeCq7c3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 153BD606A31D;
	Mon, 14 Dec 2026 03:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUeCq7c3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6B5421F01565;
	Mon, 14 Dec 2026 03:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217467;
	bh=bGt3w+98suaqslsH64WR3UDMkGJZAsM53cB3RK3T7b8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LUeCq7c3TLG8XvtrNIO1BOHaCAGAkw6PkmLyscM1NkkY5niP3q8HUBj/GHmDP3B/v
	 cueHkbdEb9Jh0S0sZfno3B+Ge3Przu8h6EOSrQtxUgo90wGri9atGVidV/sszhXDee
	 afzHxiq4OzoxpoZIZGd9TZ6Vousb2vCek//Ncle75u1przm75PTPv8cF+oepHJcwzu
	 caqIgbWrMSZ8WqfstzXLGCYNIn80Bv5ivdPvK/uWu4z5oQjkTckRnyXmIzO1XQJVv7
	 DHyIwzmaeBf2BHkt7w0jXOAB7JGr8tdbCe5j2dcdo6huFMHF1dWlZzyr5m7yWcz821
	 KdijBCiTLuRjQ==
Date: Mon, 14 Dec 2026 05:02:31 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Justin Stitt <justinstitt@google.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v2 00/32] KEYS: trusted: Embedded TPMKey policy
Message-ID: <ax9cR6WILgsqPPAD@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214021420.1799762-1-jarkko@kernel.org>

On Mon, Dec 14, 2026 at 04:13:47AM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> To unlock a disk with a PCR-bound trusted key, the initramfs currently
> sets up a TPM policy session and passes its handle to the kernel with
> policyhandle=. This series lets the initramfs load a TPMKey file [1]
> containing both the sealed disk key and the policy commands. The kernel
> checks the policy digest against authPolicy in the object's public
> area and replays the commands in its own session.
> 
> My goal is to help standardize TPMKey. I deliberately implemented a
> broad subset of the draft, including hierarchy parents, four hash
> algorithms and nested PolicyOR branches. Loading files produced by
> independent implementations gives us a way to find ambiguities in the
> draft before we commit to a common format.
> 
> POLICY ENCODING
> ===============
> 
> Section 4.1.2 of the draft [1] defines commandPolicy as a "fully
> marshalled, TPM ordered, command body". For PolicyPCR the order on the
> wire differs from the order used to calculate the policy digest:
> 
>     TPM command:    size || pcrDigest || pcrs
>     Policy hash:    pcrs || pcrDigest
> 
> I chose policy hash order for commandPolicy to match Ken Goldman's
> tsspolicymaker in ibmtss [2] and files written by openssl_tpm2_engine
> [3]. This lets the kernel hash the PCR selection and digest as stored.
> It also accepts the wire encoding used by tpm2sh 1.2.7.
> 
> For PolicyCounterTimer, tsspolicymaker hashes operandB || offset ||
> operation and uses that hash to extend the policy digest. The kernel
> reads those three fields from commandPolicy and adds the size prefix
> for operandB when it sends the command to the TPM.
> 
> I propose documenting these two exceptions in section 4.2 of the draft.
> 
> EXAMPLES
> ========
> 
> These examples use tpm2sh 1.3.0 [4] and an empty owner authorization.
> The parent handle 40000001 tells tpm2sh and the kernel to create the
> same TCG H-2 storage primary under the owner hierarchy.
> 
> 1. Unlock a disk from the initramfs
> 
> Take a plain dm-crypt volume on /dev/vdc with a 64-byte AES-XTS key
> backed up offline as volume.key. On a system using systemd-stub, PCR 7
> measures the Secure Boot policy and PCR 11 covers the unified kernel
> image and boot phases. Seal the key at the point in the initramfs
> where the disk will be unlocked:
> 
>     tpm2sh seal 40000001 sha256 -I volume.key \
>         --policy 'pcr(sha256:7,11)' -O volume.pem
> 
> On subsequent boots, load volume.pem and refer to the trusted key by
> name in the dm-crypt table:
> 
>     id=$(tpm2sh load --kernel volume -I volume.pem 40000001)
>     sectors=$(blockdev --getsz /dev/vdc)
>     dmsetup create data --table \
>         "0 $sectors crypt aes-xts-plain64 :64:trusted:volume 0 /dev/vdc 0"
>     keyctl unlink "$id" @u
> 
> dm-crypt copies the key when it loads the table, so /dev/mapper/data
> remains usable after the initramfs unlinks the key.
> 
> 2. Allow a recovery image to unlock the same disk
> 
> Boot the recovery image and save the digest of PCRs 7 and 11 at the
> disk unlock step. Carry recovery.sum back to the normal image on
> trusted media:
> 
>     bank=/sys/class/tpm/tpm0/pcr-sha256
>     cat "$bank/7" "$bank/11" | xxd -r -p | sha384sum > recovery.sum
> 
> Back in the normal image, seal the same volume key once for both boot
> paths. The first branch uses the current PCR values. The second uses
> the SHA-384 digest of the two saved SHA-256 PCR values:
> 
>     recovery=$(cut -d ' ' -f1 recovery.sum)
>     tpm2sh seal 40000001 sha384 -I volume.key \
>         --policy "pcr(sha256:7,11) or pcr(sha256:7,11:$recovery)" \
>         -O dual.pem
> 
> Replace the tpm2sh load command in example 1 with the following lines
> in both images. Use keyctl to pass the hex-encoded DER directly since
> tpm2sh 1.3.0's kernel loader only handles SHA-256 and omits PolicyOR:
> 
>     blob=$(sed '/^-----/d' dual.pem | base64 -d | xxd -p | tr -d '\n')
>     id=$(keyctl add trusted volume "load $blob" @u)
> 
> On a recovery boot PCR 11 differs, so the first PolicyPCR fails. The
> kernel issues PolicyRestart and checks the recovery measurements. Both
> images use the same volume key and dm-crypt table.
> 
> 3. Protect the EVM key across boots
> 
> EVM needs the same HMAC key on each boot to verify file metadata.
> Seal a master key to the boot measurements and use it to wrap the
> kernel-generated EVM key:
> 
>     head -c 32 /dev/urandom | tpm2sh seal 40000001 sha256 \
>         --policy 'pcr(sha256:7,11)' -O master.pem
>     tpm2sh load --kernel master -I master.pem 40000001
>     evm=$(keyctl add encrypted evm-key 'new trusted:master 32' @u)
>     keyctl pipe "$evm" > evm.blob
> 
> On subsequent boots, restore the two keys before enabling EVM:
> 
>     tpm2sh load --kernel master -I master.pem 40000001
>     keyctl add encrypted evm-key "load $(cat evm.blob)" @u
> 
> THE FIRST REVIEW
> ================
> 
> James Bottomley included policy support in his 2019 ASN.1 work and
> posted a sealed key series in 2024 [5]. I started from James Prestwood's
> asymmetric TPM key series [6] and used tpm2-tpmkey and
> tpm2-policy-language [4] as references for the decoder and compiler.
> 
> James Bottomley pointed out that the policy session must use the
> object's name algorithm. In the recovery example v1 would have used
> SHA-256 where the TPM expects SHA-384. James contributed the hash and
> HMAC helpers and the changes to KDFa and policy sessions. Following
> review by Eric Biggers and Jason Gunthorpe, the helpers use the crypto
> library in a shared TCG header to avoid a dependency on tpm.ko.
> 
> BREAKDOWN
> =========
> 
>   01-03  Share TCG algorithm identifiers and hash helpers.
>   04-13  Prepare the TPM command paths, resolve handle names up front
>          and make TPM buffer reads fallible.
>   14-19  Accept short payloads, decode optional TPMKey fields and
>          resolve hierarchy parents.
>   20-23  Add policy sessions and select the session hash.
>   24-29  Verify and replay embedded policies, including alternatives.
>   30-32  Document the TPMKey format and policy commands.
> 
> REFERENCES
> ==========
> 
> [1] ASN.1 Specification for TPM 2.0 Key Files, sections 3.1.8 and 4.1.2
>     https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.1.2
> [2] IBM TSS policy maker
>     https://github.com/kgoldman/ibmtss/blob/master/utils/policymaker.c
> [3] James Bottomley on policy hash order
>     https://lore.kernel.org/all/c63f807675e92ee291b9b4eff7f47658b24db654.camel@HansenPartnership.com/
> [4] tpm2-library and tpm2sh
>     https://github.com/jarkkojs/tpm2-library
> [5] James Bottomley's sealed key series
>     https://lore.kernel.org/all/20240524130459.21510-1-James.Bottomley@HansenPartnership.com/
> [6] James Prestwood's asymmetric key series
>     https://lore.kernel.org/all/20200518172704.29608-1-prestwoj@gmail.com/
> 
> CHANGES
> =======
> 
> v2:
> - Use the object's name algorithm for policy verification and replay
>   (SHA-1, SHA-256, SHA-384 or SHA-512). Handle partial KDFa blocks.
> - Split the HMAC changes out of the policy session patch. Keep salting
>   and parameter encryption conditional on CONFIG_TCG_TPM2_HMAC.
> - Follow the policy digest order for PolicyPCR and PolicyCounterTimer.
>   Also accept the TPM wire encoding of PolicyPCR used by tpm2sh 1.2.7.
> - Support nested PolicyOR branches with PolicyRestart. Raise the limits
>   to 24 commands and 2048 bytes to fit eight SHA-512 PCR branches.
> - Decode and verify the blob before acquiring the TPM. Check the primary
>   name, response session attributes and unseal parameter size.
> - Split up the preparatory changes and expand the TPMKey documentation.
> 
> VERSIONS
> ========
> 
> [v1] https://lore.kernel.org/r/20261207163555.1045690-1-jarkko@kernel.org
> 
> Cc: keyrings@vger.kernel.org
> Cc: linux-doc@vger.kernel.org
> Cc: linux-integrity@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-security-module@vger.kernel.org
> Cc: Alec Brown <alec.r.brown@oracle.com>
> Cc: Ard Biesheuvel <ardb@kernel.org>
> Cc: "Daniel P. Smith" <dpsmith@apertussolutions.com>
> Cc: David Howells <dhowells@redhat.com>
> Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
> Cc: Eric Snowberg <eric.snowberg@oracle.com>
> Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
> Cc: James Morris <jmorris@namei.org>
> Cc: Jarkko Sakkinen <jarkko@kernel.org>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: Jonathan McDowell <noodles@meta.com>
> Cc: Justin Stitt <justinstitt@google.com>
> Cc: Mimi Zohar <zohar@linux.ibm.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Peter Huewe <peterhuewe@gmx.de>
> Cc: Randy Dunlap <rdunlap@infradead.org>
> Cc: Roberto Sassu <roberto.sassu@huawei.com>
> Cc: Ross Philipson <ross.philipson@gmail.com>
> Cc: "Serge E. Hallyn" <serge@hallyn.com>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> 
> James Bottomley (3):
>   tcg: Add hash and HMAC helpers for TCG algorithm identifiers
>   tpm2-sessions: Handle partial output blocks in tpm2_kdfa()
>   tpm2-sessions: Use the object name algorithm for policy sessions
> 
> Jarkko Sakkinen (29):
>   tcg: Move algorithm identifiers to linux/tcg.h
>   MAINTAINERS: Add an entry for the TCG headers
>   tpm: Use a static template in tpm2_create_primary()
>   KEYS: trusted: Validate public_len before reading key attributes
>   tpm2-sessions: Drop TPM2_NAME_SIZE
>   KEYS: trusted: Open code tpm2_buf_append_auth()
>   KEYS: trusted: Remove dead branch from tpm2_unseal_cmd
>   tpm2-sessions: Sequence offset updates in tpm2_read_public()
>   tpm2-sessions: Export tpm2_read_public()
>   tpm2-sessions: Resolve handle names before building commands
>   tpm-buf: Make tpm_buf_read*() fallible
>   tpm2-sessions: Authenticate the session attributes in the response
>   KEYS: trusted: Accept short TPMKey unseal payloads
>   tpm: Export tpm2_create_primary()
>   tpm: Validate the primary before returning its handle
>   tpm: Allow persistent hierarchies in tpm2_create_primary()
>   KEYS: trusted: Recognize optional TPMKey fields
>   KEYS: trusted: Resolve TPMKey hierarchy parents
>   tpm2-sessions: Decouple session HMACs from bus encryption
>   tpm2-sessions: Add SHA-256 policy sessions
>   KEYS: trusted: Verify embedded TPMKey policies
>   KEYS: trusted: Decode TPMKey blobs before taking TPM operations
>   KEYS: trusted: Validate the TPM2_Unseal response parameter area
>   KEYS: trusted: Replay embedded TPMKey policies on unseal
>   KEYS: trusted: Make room for larger TPMKey policies
>   KEYS: trusted: Support TPMKey PolicyOR branches
>   docs: trusted-encrypted: Correct the TPMKey field descriptions
>   docs: trusted-encrypted: Document TPMKey fields and hierarchy parents
>   docs: trusted-encrypted: Describe embedded TPMKey policies
> 
>  .../security/keys/trusted-encrypted.rst       |  103 +-
>  MAINTAINERS                                   |    9 +
>  drivers/char/tpm/Kconfig                      |    6 +-
>  drivers/char/tpm/tpm-buf.c                    |   56 +-
>  drivers/char/tpm/tpm-chip.c                   |    2 -
>  drivers/char/tpm/tpm-sysfs.c                  |   26 +-
>  drivers/char/tpm/tpm1-cmd.c                   |    2 +-
>  drivers/char/tpm/tpm2-cmd.c                   |   19 +-
>  drivers/char/tpm/tpm2-sessions.c              | 1079 +++++++++--------
>  include/keys/trusted-type.h                   |    6 +-
>  include/linux/tcg.h                           |   21 +
>  include/linux/tcg_hash.h                      |  156 +++
>  include/linux/tpm.h                           |   47 +-
>  include/linux/tpm_buf.h                       |    6 +-
>  include/linux/tpm_command.h                   |   35 +-
>  security/integrity/ima/ima_crypto.c           |    4 +-
>  security/keys/trusted-keys/tpm2key.asn1       |   15 +
>  security/keys/trusted-keys/trusted_core.c     |    2 +
>  security/keys/trusted-keys/trusted_tpm2.c     |  731 +++++++++--
>  19 files changed, 1541 insertions(+), 784 deletions(-)
>  create mode 100644 include/linux/tcg.h
>  create mode 100644 include/linux/tcg_hash.h
> 
> 
> base-commit: e1a93c1918306748a44cba93fdb3acc0cbfc2c68
> --
> 2.47.3
> 

This all inherits from tpm2-protocol Rust crate and tpm2sh cli.

I did the user space first in order to test the reliability of the
algorithms, and let it mature for some time, and get some real-world 3rd
party use.

Doing the kernel implementation was really just following the known good
patterns then.

I think low amount of Sashiko (trivial) issues reflects that this was
a good path despite expansion.

Br, Jarkko
