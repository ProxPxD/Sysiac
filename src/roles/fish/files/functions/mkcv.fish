function mkcv
    set -l user_name 'Piotr_Maliszewski'
    set -l name $argv[1]
    set -l role 'Software Engineer'
    if test (count $argv) -ge 2
        set role (string join _ argv[2..-1])
    end
    set -l role (
        string replace -ar ' ?& ?' '_and_' -- $role |
        string replace -a ' ' '_'
    )

    cd ~/job/companies/
    mkdir -p $name
    cd $name
    mv ~/Downloads/{$user_name}_Modular_CV.pdf ./{$user_name}_{$role}_CV.pdf
end
